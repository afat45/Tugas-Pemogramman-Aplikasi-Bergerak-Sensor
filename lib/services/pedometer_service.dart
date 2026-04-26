import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';

class PedometerService {
  static final PedometerService _instance = PedometerService._internal();

  factory PedometerService() {
    return _instance;
  }

  PedometerService._internal();

  Future<bool> requestPermission() async {
    try {
      final status = await Permission.activityRecognition.request();
      return status.isDenied ? false : true;
    } catch (e) {
      print('Error requesting activity recognition permission: $e');
      return false;
    }
  }

  Stream<StepCount> getStepCountStream() {
    return Pedometer.stepCountStream;
  }

  Stream<PedestrianStatus> getPedestrianStatusStream() {
    return Pedometer.pedestrianStatusStream;
  }

  // Calculate calories based on steps
  // Average person burns about 0.04 kcal per step
  double calculateCalories(int steps) {
    return steps * 0.04;
  }

  // Calculate distance based on steps
  // Average step length is 0.78 meters
  double calculateDistance(int steps) {
    return (steps * 0.78) / 1000; // in km
  }
}

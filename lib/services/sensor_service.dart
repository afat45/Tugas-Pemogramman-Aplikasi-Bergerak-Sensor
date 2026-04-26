import 'package:sensors_plus/sensors_plus.dart';
import 'package:tugas2/models/sensor_data.dart';

class SensorService {
  static final SensorService _instance = SensorService._internal();

  factory SensorService() {
    return _instance;
  }

  SensorService._internal();

  // Accelerometer data stream
  Stream<SensorData> getAccelerometerStream() {
    return accelerometerEvents.map((AccelerometerEvent event) {
      return SensorData(
        x: event.x,
        y: event.y,
        z: event.z,
        timestamp: DateTime.now(),
      );
    });
  }

  // Gyroscope data stream
  Stream<SensorData> getGyroscopeStream() {
    return gyroscopeEvents.map((GyroscopeEvent event) {
      return SensorData(
        x: event.x,
        y: event.y,
        z: event.z,
        timestamp: DateTime.now(),
      );
    });
  }

  // User accelerometer data stream (filtered gravity)
  Stream<SensorData> getUserAccelerometerStream() {
    return userAccelerometerEvents.map((UserAccelerometerEvent event) {
      return SensorData(
        x: event.x,
        y: event.y,
        z: event.z,
        timestamp: DateTime.now(),
      );
    });
  }

  // Calculate activity level from accelerometer magnitude
  double calculateActivityLevel(double magnitude) {
    // Normalize magnitude to 0-100 scale
    // Resting: 0-5
    // Mild activity: 5-20
    // Moderate activity: 20-50
    // Intense activity: 50+
    if (magnitude < 5) return 0;
    if (magnitude < 20) return 25;
    if (magnitude < 50) return 50;
    return (magnitude / 50 * 100).clamp(0, 100);
  }
}

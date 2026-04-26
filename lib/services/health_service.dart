import 'package:health/health.dart';

class HealthService {
  static final HealthService _instance = HealthService._internal();
  final Health _health = Health();

  factory HealthService() {
    return _instance;
  }

  HealthService._internal();

  Future<bool> requestPermission() async {
    final types = [
      HealthDataType.HEART_RATE,
      HealthDataType.SLEEP_IN_BED,
    ];

    final permissions = [
      HealthDataAccess.READ_WRITE,
      HealthDataAccess.READ_WRITE,
    ];

    return await _health.requestAuthorization(
      types,
      permissions: permissions,
    );
  }

  Future<int?> getHeartRate() async {
    try {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(hours: 1));

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        types: [HealthDataType.HEART_RATE],
        startTime: yesterday,
        endTime: now,
      );

      if (healthData.isNotEmpty) {
        final lastHeartRate = healthData.last.value as int;
        return lastHeartRate;
      }
      return null;
    } catch (e) {
      print('Error getting heart rate: $e');
      return null;
    }
  }

  Future<Stream<HealthDataPoint>> getHeartRateStream() async {
    try {
      await requestPermission();
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(hours: 1));

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        types: [HealthDataType.HEART_RATE],
        startTime: yesterday,
        endTime: now,
      );

      return Stream.fromIterable(healthData);
    } catch (e) {
      print('Error getting heart rate stream: $e');
      return Stream.empty();
    }
  }

  Future<int?> getSleepDuration() async {
    try {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(days: 1));

      List<HealthDataPoint> healthData = await _health.getHealthDataFromTypes(
        types: [HealthDataType.SLEEP_IN_BED],
        startTime: yesterday,
        endTime: now,
      );

      if (healthData.isNotEmpty) {
        int totalMinutes = 0;
        for (var data in healthData) {
          if (data.value is Duration) {
            totalMinutes += (data.value as Duration).inMinutes;
          }
        }
        return totalMinutes;
      }
      return null;
    } catch (e) {
      print('Error getting sleep data: $e');
      return null;
    }
  }
}

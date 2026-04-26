import 'package:hive_flutter/hive_flutter.dart';
import 'package:tugas2/models/fitness_data.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  static const String fitnessDataBoxName = 'fitness_data';
  static const String settingsBoxName = 'settings';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(fitnessDataBoxName);
    await Hive.openBox<dynamic>(settingsBoxName);
  }

  // Save fitness data
  Future<void> saveFitnessData(FitnessData data) async {
    final box = Hive.box<String>(fitnessDataBoxName);
    final key = data.date.toIso8601String().split('T')[0]; // Use date as key
    await box.put(key, _fitnessDataToJson(data));
  }

  // Get fitness data for a specific date
  FitnessData? getFitnessData(DateTime date) {
    final box = Hive.box<String>(fitnessDataBoxName);
    final key = date.toIso8601String().split('T')[0];
    final data = box.get(key);
    if (data != null) {
      return _jsonToFitnessData(data);
    }
    return null;
  }

  // Get fitness data for date range
  List<FitnessData> getFitnessDataRange(DateTime start, DateTime end) {
    final box = Hive.box<String>(fitnessDataBoxName);
    final result = <FitnessData>[];

    for (var i = 0; i <= end.difference(start).inDays; i++) {
      final date = start.add(Duration(days: i));
      final key = date.toIso8601String().split('T')[0];
      final data = box.get(key);
      if (data != null) {
        result.add(_jsonToFitnessData(data));
      }
    }

    return result;
  }

  // Get all fitness data
  List<FitnessData> getAllFitnessData() {
    final box = Hive.box<String>(fitnessDataBoxName);
    return box.values
        .map((data) => _jsonToFitnessData(data))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // Update fitness data
  Future<void> updateFitnessData(FitnessData data) async {
    await saveFitnessData(data);
  }

  // Delete fitness data for a date
  Future<void> deleteFitnessData(DateTime date) async {
    final box = Hive.box<String>(fitnessDataBoxName);
    final key = date.toIso8601String().split('T')[0];
    await box.delete(key);
  }

  // Settings
  Future<void> saveSetting(String key, dynamic value) async {
    final box = Hive.box<dynamic>(settingsBoxName);
    await box.put(key, value);
  }

  dynamic getSetting(String key, {dynamic defaultValue}) {
    final box = Hive.box<dynamic>(settingsBoxName);
    return box.get(key, defaultValue: defaultValue);
  }

  // Helper methods
  String _fitnessDataToJson(FitnessData data) {
    // Simple JSON serialization
    return '${data.date.toIso8601String()},${data.steps},${data.distance},${data.calories},${data.heartRate},${data.speed},${data.altitude},${data.latitude},${data.longitude},${data.sleepDuration}';
  }

  FitnessData _jsonToFitnessData(String json) {
    final parts = json.split(',');
    return FitnessData(
      date: DateTime.parse(parts[0]),
      steps: int.parse(parts[1]),
      distance: double.parse(parts[2]),
      calories: double.parse(parts[3]),
      heartRate: double.parse(parts[4]),
      speed: double.parse(parts[5]),
      altitude: double.parse(parts[6]),
      latitude: double.parse(parts[7]),
      longitude: double.parse(parts[8]),
      sleepDuration: int.parse(parts[9]),
    );
  }
}

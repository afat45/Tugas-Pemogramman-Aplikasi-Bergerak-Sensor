import 'package:flutter/material.dart';
import 'package:pedometer/pedometer.dart';
import 'package:tugas2/models/fitness_data.dart';
import 'package:tugas2/services/storage_service.dart';
import 'package:tugas2/services/pedometer_service.dart';
import 'package:tugas2/services/health_service.dart';
import 'package:tugas2/services/location_service.dart';

class FitnessProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  final PedometerService _pedometerService = PedometerService();
  final HealthService _healthService = HealthService();
  final LocationService _locationService = LocationService();

  FitnessData? _todayData;
  int _currentSteps = 0;
  int _heartRate = 0;
  int _sleepDuration = 0;
  bool _isLoading = false;

  FitnessData? get todayData => _todayData;
  int get currentSteps => _currentSteps;
  int get heartRate => _heartRate;
  int get sleepDuration => _sleepDuration;
  bool get isLoading => _isLoading;

  FitnessProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    await initializeSensors();
    await loadTodayData();
  }

  Future<void> initializeSensors() async {
    try {
      // Request permissions for all sensors
      await _pedometerService.requestPermission();
      await _healthService.requestPermission();
      await _locationService.requestPermission();

      // Start listening to pedometer
      _pedometerService.getStepCountStream().listen((StepCount event) {
        _currentSteps = event.steps;
        _updateTodayData();
        notifyListeners();
      });

      // Get initial heart rate
      final hr = await _healthService.getHeartRate();
      if (hr != null) {
        _heartRate = hr;
        _updateTodayData();
      }

      // Get initial sleep duration
      final sleep = await _healthService.getSleepDuration();
      if (sleep != null) {
        _sleepDuration = sleep;
        _updateTodayData();
      }
    } catch (e) {
      print('Error initializing sensors: $e');
    }
  }

  Future<void> loadTodayData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final today = DateTime.now();
      var data = _storageService.getFitnessData(today);

      if (data == null) {
        data = FitnessData(
          date: today,
          steps: _currentSteps,
          distance: _pedometerService.calculateDistance(_currentSteps),
          calories: _pedometerService.calculateCalories(_currentSteps),
          heartRate: _heartRate.toDouble(),
          sleepDuration: _sleepDuration,
        );
      }

      _todayData = data;
    } catch (e) {
      print('Error loading today data: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  void _updateTodayData() {
    if (_todayData != null) {
      _todayData = FitnessData(
        date: _todayData!.date,
        steps: _currentSteps,
        distance: _pedometerService.calculateDistance(_currentSteps),
        calories: _pedometerService.calculateCalories(_currentSteps),
        heartRate: _heartRate.toDouble(),
        altitude: _todayData!.altitude,
        latitude: _todayData!.latitude,
        longitude: _todayData!.longitude,
        sleepDuration: _sleepDuration,
        speed: _todayData!.speed,
      );
      _storageService.saveFitnessData(_todayData!);
    }
  }

  Future<void> saveFitnessData(FitnessData data) async {
    await _storageService.saveFitnessData(data);
    notifyListeners();
  }

  List<FitnessData> getWeeklyData() {
    final today = DateTime.now();
    final weekAgo = today.subtract(const Duration(days: 7));
    return _storageService.getFitnessDataRange(weekAgo, today);
  }

  List<FitnessData> getMonthlyData() {
    final today = DateTime.now();
    final monthAgo = today.subtract(const Duration(days: 30));
    return _storageService.getFitnessDataRange(monthAgo, today);
  }

  int getTotalSteps(List<FitnessData> dataList) {
    return dataList.fold(0, (sum, data) => sum + data.steps);
  }

  double getTotalDistance(List<FitnessData> dataList) {
    return dataList.fold(0.0, (sum, data) => sum + data.distance);
  }

  double getTotalCalories(List<FitnessData> dataList) {
    return dataList.fold(0.0, (sum, data) => sum + data.calories);
  }

  double getAverageHeartRate(List<FitnessData> dataList) {
    if (dataList.isEmpty) return 0;
    final sum = dataList.fold(0.0, (sum, data) => sum + data.heartRate);
    return sum / dataList.length;
  }

  int getTotalSleep(List<FitnessData> dataList) {
    return dataList.fold(0, (sum, data) => sum + data.sleepDuration);
  }
}

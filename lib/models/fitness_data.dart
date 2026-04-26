class FitnessData {
  final DateTime date;
  final int steps;
  final double distance; // in kilometers
  final double calories;
  final double heartRate;
  final double speed; // km/h
  final double altitude; // meters
  final double latitude;
  final double longitude;
  final int sleepDuration; // in minutes

  FitnessData({
    required this.date,
    required this.steps,
    this.distance = 0.0,
    this.calories = 0.0,
    this.heartRate = 0.0,
    this.speed = 0.0,
    this.altitude = 0.0,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.sleepDuration = 0,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'steps': steps,
      'distance': distance,
      'calories': calories,
      'heartRate': heartRate,
      'speed': speed,
      'altitude': altitude,
      'latitude': latitude,
      'longitude': longitude,
      'sleepDuration': sleepDuration,
    };
  }

  // Create from JSON
  factory FitnessData.fromJson(Map<dynamic, dynamic> json) {
    return FitnessData(
      date: DateTime.parse(json['date'] as String),
      steps: json['steps'] as int? ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      calories: (json['calories'] as num?)?.toDouble() ?? 0.0,
      heartRate: (json['heartRate'] as num?)?.toDouble() ?? 0.0,
      speed: (json['speed'] as num?)?.toDouble() ?? 0.0,
      altitude: (json['altitude'] as num?)?.toDouble() ?? 0.0,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      sleepDuration: json['sleepDuration'] as int? ?? 0,
    );
  }
}

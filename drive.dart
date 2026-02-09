class Drive {
  final int? id;
  final DateTime startTime;
  final DateTime? endTime;
  final double distance; // in kilometers
  final double maxSpeed; // in km/h
  final double avgSpeed; // in km/h
  final int duration; // in seconds
  final String? notes;

  Drive({
    this.id,
    required this.startTime,
    this.endTime,
    required this.distance,
    required this.maxSpeed,
    required this.avgSpeed,
    required this.duration,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'distance': distance,
      'maxSpeed': maxSpeed,
      'avgSpeed': avgSpeed,
      'duration': duration,
      'notes': notes,
    };
  }

  factory Drive.fromMap(Map<String, dynamic> map) {
    return Drive(
      id: map['id'],
      startTime: DateTime.parse(map['startTime']),
      endTime: map['endTime'] != null ? DateTime.parse(map['endTime']) : null,
      distance: map['distance'],
      maxSpeed: map['maxSpeed'],
      avgSpeed: map['avgSpeed'],
      duration: map['duration'],
      notes: map['notes'],
    );
  }

  String get formattedDuration {
    final hours = duration ~/ 3600;
    final minutes = (duration % 3600) ~/ 60;
    final seconds = duration % 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  String get formattedDistance {
    return '${distance.toStringAsFixed(2)} km';
  }

  String get formattedMaxSpeed {
    return '${maxSpeed.toStringAsFixed(1)} km/h';
  }

  String get formattedAvgSpeed {
    return '${avgSpeed.toStringAsFixed(1)} km/h';
  }
}

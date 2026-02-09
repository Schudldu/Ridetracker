import 'dart:async';
import 'package:geolocator/geolocator.dart';

class TrackingService {
  static final TrackingService instance = TrackingService._init();
  TrackingService._init();

  StreamSubscription<Position>? _positionStream;
  
  double _totalDistance = 0;
  double _maxSpeed = 0;
  double _totalSpeed = 0;
  int _speedReadings = 0;
  Position? _lastPosition;
  DateTime? _startTime;

  double get totalDistance => _totalDistance;
  double get maxSpeed => _maxSpeed;
  double get avgSpeed => _speedReadings > 0 ? _totalSpeed / _speedReadings : 0;
  DateTime? get startTime => _startTime;

  Future<bool> checkPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<void> startTracking(Function(Position) onPositionUpdate) async {
    _totalDistance = 0;
    _maxSpeed = 0;
    _totalSpeed = 0;
    _speedReadings = 0;
    _lastPosition = null;
    _startTime = DateTime.now();

    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Update every 10 meters
    );

    _positionStream = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position position) {
      if (_lastPosition != null) {
        double distance = Geolocator.distanceBetween(
          _lastPosition!.latitude,
          _lastPosition!.longitude,
          position.latitude,
          position.longitude,
        ) / 1000; // Convert to km

        _totalDistance += distance;
      }

      // Speed in km/h
      double speed = position.speed * 3.6;
      if (speed > _maxSpeed) {
        _maxSpeed = speed;
      }
      
      _totalSpeed += speed;
      _speedReadings++;

      _lastPosition = position;
      onPositionUpdate(position);
    });
  }

  void stopTracking() {
    _positionStream?.cancel();
    _positionStream = null;
  }

  void reset() {
    _totalDistance = 0;
    _maxSpeed = 0;
    _totalSpeed = 0;
    _speedReadings = 0;
    _lastPosition = null;
    _startTime = null;
  }

  int get duration {
    if (_startTime == null) return 0;
    return DateTime.now().difference(_startTime!).inSeconds;
  }
}

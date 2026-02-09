import 'package:flutter/material.dart';
import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:drive_tracker/services/tracking_service.dart';
import 'package:drive_tracker/services/database_service.dart';
import 'package:drive_tracker/models/drive.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  bool _isTracking = false;
  double _currentSpeed = 0;
  Timer? _timer;
  
  final TrackingService _trackingService = TrackingService.instance;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _toggleTracking() async {
    if (!_isTracking) {
      // Start tracking
      bool hasPermission = await _trackingService.checkPermissions();
      if (!hasPermission) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('GPS-Berechtigung erforderlich'),
            ),
          );
        }
        return;
      }

      await _trackingService.startTracking((Position position) {
        if (mounted) {
          setState(() {
            _currentSpeed = position.speed * 3.6; // Convert to km/h
          });
        }
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (mounted) {
          setState(() {});
        }
      });

      setState(() {
        _isTracking = true;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tracking gestartet'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } else {
      // Stop tracking
      _trackingService.stopTracking();
      _timer?.cancel();

      final drive = Drive(
        startTime: _trackingService.startTime!,
        endTime: DateTime.now(),
        distance: _trackingService.totalDistance,
        maxSpeed: _trackingService.maxSpeed,
        avgSpeed: _trackingService.avgSpeed,
        duration: _trackingService.duration,
      );

      await DatabaseService.instance.createDrive(drive);

      if (mounted) {
        _showDriveSummary(drive);
      }

      _trackingService.reset();
      setState(() {
        _isTracking = false;
        _currentSpeed = 0;
      });
    }
  }

  void _showDriveSummary(Drive drive) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Fahrt beendet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Strecke: ${drive.formattedDistance}'),
            Text('Dauer: ${drive.formattedDuration}'),
            Text('Ø Geschwindigkeit: ${drive.formattedAvgSpeed}'),
            Text('Max. Geschwindigkeit: ${drive.formattedMaxSpeed}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drive Tracker'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isTracking) ...[
                _buildStatCard(
                  'Aktuelle Geschwindigkeit',
                  '${_currentSpeed.toStringAsFixed(1)} km/h',
                  Icons.speed,
                  Colors.blue,
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  'Strecke',
                  '${_trackingService.totalDistance.toStringAsFixed(2)} km',
                  Icons.route,
                  Colors.green,
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  'Höchstgeschwindigkeit',
                  '${_trackingService.maxSpeed.toStringAsFixed(1)} km/h',
                  Icons.speed,
                  Colors.red,
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  'Ø Geschwindigkeit',
                  '${_trackingService.avgSpeed.toStringAsFixed(1)} km/h',
                  Icons.speed,
                  Colors.orange,
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  'Dauer',
                  _formatDuration(_trackingService.duration),
                  Icons.timer,
                  Colors.purple,
                ),
              ] else ...[
                Icon(
                  Icons.directions_car,
                  size: 120,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                ),
                const SizedBox(height: 32),
                Text(
                  'Bereit zum Fahren',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                Text(
                  'Drücke den Button um die Aufzeichnung zu starten',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
              const SizedBox(height: 48),
              SizedBox(
                width: 200,
                height: 200,
                child: FloatingActionButton(
                  onPressed: _toggleTracking,
                  backgroundColor: _isTracking ? Colors.red : Colors.green,
                  child: Icon(
                    _isTracking ? Icons.stop : Icons.play_arrow,
                    size: 80,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m ${secs}s';
    } else if (minutes > 0) {
      return '${minutes}m ${secs}s';
    } else {
      return '${secs}s';
    }
  }
}

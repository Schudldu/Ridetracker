import 'package:flutter/material.dart';
import 'package:drive_tracker/models/drive.dart';
import 'package:drive_tracker/services/database_service.dart';
import 'package:intl/intl.dart';

class DrivesListScreen extends StatefulWidget {
  const DrivesListScreen({super.key});

  @override
  State<DrivesListScreen> createState() => _DrivesListScreenState();
}

class _DrivesListScreenState extends State<DrivesListScreen> {
  List<Drive> _drives = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDrives();
  }

  Future<void> _loadDrives() async {
    setState(() {
      _isLoading = true;
    });

    final drives = await DatabaseService.instance.getAllDrives();
    
    setState(() {
      _drives = drives;
      _isLoading = false;
    });
  }

  Future<void> _deleteDrive(int id) async {
    await DatabaseService.instance.deleteDrive(id);
    _loadDrives();
  }

  void _showDriveDetails(Drive drive) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Fahrt vom ${DateFormat('dd.MM.yyyy HH:mm').format(drive.startTime)}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow(Icons.route, 'Strecke', drive.formattedDistance),
              const SizedBox(height: 8),
              _buildDetailRow(Icons.timer, 'Dauer', drive.formattedDuration),
              const SizedBox(height: 8),
              _buildDetailRow(Icons.speed, 'Ø Geschwindigkeit', drive.formattedAvgSpeed),
              const SizedBox(height: 8),
              _buildDetailRow(Icons.speed, 'Max. Geschwindigkeit', drive.formattedMaxSpeed),
              const SizedBox(height: 8),
              _buildDetailRow(Icons.calendar_today, 'Start', DateFormat('dd.MM.yyyy HH:mm').format(drive.startTime)),
              if (drive.endTime != null) ...[
                const SizedBox(height: 8),
                _buildDetailRow(Icons.calendar_today, 'Ende', DateFormat('dd.MM.yyyy HH:mm').format(drive.endTime!)),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _confirmDelete(drive.id!);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Löschen'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Schließen'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Fahrt löschen'),
        content: const Text('Möchtest du diese Fahrt wirklich löschen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () {
              _deleteDrive(id);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Löschen'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meine Fahrten'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _drives.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.directions_car_outlined,
                        size: 80,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Noch keine Fahrten aufgezeichnet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadDrives,
                  child: ListView.builder(
                    itemCount: _drives.length,
                    padding: const EdgeInsets.all(8),
                    itemBuilder: (context, index) {
                      final drive = _drives[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue,
                            child: const Icon(Icons.directions_car, color: Colors.white),
                          ),
                          title: Text(
                            DateFormat('dd.MM.yyyy HH:mm').format(drive.startTime),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${drive.formattedDistance} • ${drive.formattedDuration} • Ø ${drive.formattedAvgSpeed}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _showDriveDetails(drive),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}

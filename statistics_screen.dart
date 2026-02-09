import 'package:flutter/material.dart';
import 'package:drive_tracker/services/database_service.dart';
import 'package:intl/intl.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  Map<String, dynamic> _stats = {};
  bool _isLoading = true;
  double _monthlyDistance = 0;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    setState(() {
      _isLoading = true;
    });

    final stats = await DatabaseService.instance.getStatistics();
    final now = DateTime.now();
    final monthlyDistance = await DatabaseService.instance.getMonthlyDistance(now.year, now.month);
    
    setState(() {
      _stats = stats;
      _monthlyDistance = monthlyDistance;
      _isLoading = false;
    });
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistiken'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadStatistics,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _stats['totalDrives'] == 0
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.bar_chart_outlined,
                        size: 80,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Noch keine Statistiken verfügbar',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Starte deine erste Fahrt!',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadStatistics,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildSectionTitle('Gesamtübersicht'),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Gesamtstrecke',
                        '${_stats['totalDistance'].toStringAsFixed(2)} km',
                        Icons.route,
                        Colors.blue,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Anzahl Fahrten',
                        '${_stats['totalDrives']}',
                        Icons.list,
                        Colors.green,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Gesamtfahrzeit',
                        _formatDuration(_stats['totalDuration']),
                        Icons.timer,
                        Colors.orange,
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Aktueller Monat (${DateFormat('MMMM yyyy', 'de').format(DateTime.now())})'),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Strecke im Monat',
                        '${_monthlyDistance.toStringAsFixed(2)} km',
                        Icons.calendar_today,
                        Colors.purple,
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Rekorde'),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Längste Fahrt',
                        '${_stats['longestDrive'].toStringAsFixed(2)} km',
                        Icons.emoji_events,
                        Colors.amber,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Höchstgeschwindigkeit',
                        '${_stats['fastestDrive'].toStringAsFixed(1)} km/h',
                        Icons.speed,
                        Colors.red,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Ø Streckenlänge',
                        '${_stats['avgDriveDistance'].toStringAsFixed(2)} km',
                        Icons.show_chart,
                        Colors.teal,
                      ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Umwelt'),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'CO₂ bei Elektroauto',
                        '0 kg',
                        Icons.eco,
                        Colors.green.shade700,
                      ),
                      const SizedBox(height: 12),
                      _buildStatCard(
                        'Eingesparte CO₂ vs. Verbrenner*',
                        '${(_stats['totalDistance'] * 0.15).toStringAsFixed(1)} kg',
                        Icons.energy_savings_leaf,
                        Colors.lightGreen,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '* Annahme: 150g CO₂/km bei Verbrenner',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(width: 20),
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
                  const SizedBox(height: 6),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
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
}

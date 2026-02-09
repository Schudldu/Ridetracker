import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:drive_tracker/models/drive.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('drives.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE drives (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        startTime TEXT NOT NULL,
        endTime TEXT,
        distance REAL NOT NULL,
        maxSpeed REAL NOT NULL,
        avgSpeed REAL NOT NULL,
        duration INTEGER NOT NULL,
        notes TEXT
      )
    ''');
  }

  Future<int> createDrive(Drive drive) async {
    final db = await instance.database;
    return await db.insert('drives', drive.toMap());
  }

  Future<List<Drive>> getAllDrives() async {
    final db = await instance.database;
    final result = await db.query(
      'drives',
      orderBy: 'startTime DESC',
    );
    return result.map((map) => Drive.fromMap(map)).toList();
  }

  Future<Drive?> getDrive(int id) async {
    final db = await instance.database;
    final maps = await db.query(
      'drives',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Drive.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateDrive(Drive drive) async {
    final db = await instance.database;
    return db.update(
      'drives',
      drive.toMap(),
      where: 'id = ?',
      whereArgs: [drive.id],
    );
  }

  Future<int> deleteDrive(int id) async {
    final db = await instance.database;
    return await db.delete(
      'drives',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>> getStatistics() async {
    final db = await instance.database;
    final drives = await getAllDrives();

    if (drives.isEmpty) {
      return {
        'totalDistance': 0.0,
        'totalDrives': 0,
        'totalDuration': 0,
        'longestDrive': 0.0,
        'fastestDrive': 0.0,
        'avgDriveDistance': 0.0,
      };
    }

    double totalDistance = 0;
    double longestDrive = 0;
    double fastestDrive = 0;
    int totalDuration = 0;

    for (var drive in drives) {
      totalDistance += drive.distance;
      totalDuration += drive.duration;
      if (drive.distance > longestDrive) longestDrive = drive.distance;
      if (drive.maxSpeed > fastestDrive) fastestDrive = drive.maxSpeed;
    }

    return {
      'totalDistance': totalDistance,
      'totalDrives': drives.length,
      'totalDuration': totalDuration,
      'longestDrive': longestDrive,
      'fastestDrive': fastestDrive,
      'avgDriveDistance': totalDistance / drives.length,
    };
  }

  Future<double> getMonthlyDistance(int year, int month) async {
    final drives = await getAllDrives();
    double monthlyDistance = 0;

    for (var drive in drives) {
      if (drive.startTime.year == year && drive.startTime.month == month) {
        monthlyDistance += drive.distance;
      }
    }

    return monthlyDistance;
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

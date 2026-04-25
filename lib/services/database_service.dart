import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class DatabaseService {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'kidlearn.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE history(
            id        INTEGER PRIMARY KEY AUTOINCREMENT,
            labelEn   TEXT,
            labelFr   TEXT,
            labelAr   TEXT,
            imagePath TEXT,
            date      TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertResult(
      String labelEn, String labelFr, String labelAr, String imagePath) async {
    try {
      final db = await database;
      await db.insert('history', {
        'labelEn':   labelEn,
        'labelFr':   labelFr,
        'labelAr':   labelAr,
        'imagePath': imagePath,
        'date':      DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('DB Error: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getHistory() async {
    try {
      final db = await database;
      return await db.query('history', orderBy: 'id DESC');
    } catch (e) {
      print('DB Error: $e');
      return [];
    }
  }

  Future<void> deleteResult(int id) async {
    try {
      final db = await database;
      await db.delete('history', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      print('DB Error: $e');
    }
  }

  Future<void> clearAll() async {
    try {
      final db = await database;
      await db.delete('history');
    } catch (e) {
      print('DB Error: $e');
    }
  }
}
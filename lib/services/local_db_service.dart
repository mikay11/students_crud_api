import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDBService {
  static Database? _db;
  static const String _dbName = 'tcgc_students.db';
  static const int _dbVersion = 1;

  static Future<Database> get db async {
    _db ??= await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, v) async {
        await db.execute('''
          CREATE TABLE students (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            course TEXT NOT NULL,
            year INTEGER NOT NULL,
            created_at TEXT DEFAULT CURRENT_TIMESTAMP,
            is_synced INTEGER DEFAULT 0
          )
        ''');
      },
    );
  }

  static Future<int> insertStudent(Map<String, dynamic> data) async {
    final database = await db;
    return database.insert('students', {
      ...data,
      'is_synced': 0,
    });
  }

  static Future<List<Map<String, dynamic>>> getStudents() async {
    final database = await db;
    return database.query('students', orderBy: 'id DESC');
  }

  static Future<int> updateStudent(int id, Map<String, dynamic> data) async {
    final database = await db;
    return database.update(
      'students',
      {...data, 'is_synced': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> deleteStudent(int id) async {
    final database = await db;
    return database.delete('students', where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> getNextId() async {
    final database = await db;
    final result = await database.rawQuery('SELECT MAX(id) as max_id FROM students');
    final maxId = result.first['max_id'] ?? 0;
    return (maxId as int) + 1;
  }
}
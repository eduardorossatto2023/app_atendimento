import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
src/models/attendance.dart';

class attendance_dao {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _init_db();
    return _database!;
  }

  Future<Database> _init_db() async {
    final db_path = await getDatabasesPath();
    final path = join(db_path, 'attendances.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE attendances(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            status INTEGER,
            notes TEXT,
            image_path TEXT,
            deleted INTEGER,
            created_at TEXT,
            updated_at TEXT,
            finished_at TEXT
          )
        ''');
      },
    );
  }

  Future<int> insert(attendance model) async {
    final db = await database;
    return db.insert('attendances', model.to_map());
  }

  Future<int> update(attendance model) async {
    final db = await database;
    return db.update('attendances', model.to_map(), where: 'id = ?', whereArgs: [model.id]);
  }

  Future<List<attendance>> get_all() async {
    final db = await database;
    final res = await db.query('attendances', where: 'deleted IS NULL OR deleted = 0');
    return res.map((e) => attendance.from_map(e)).toList();
  }

  Future<attendance?> get_by_id(int id) async {
    final db = await database;
    final res = await db.query('attendances', where: 'id = ?', whereArgs: [id]);
    if (res.isEmpty) return null;
    return attendance.from_map(res.first);
  }
}

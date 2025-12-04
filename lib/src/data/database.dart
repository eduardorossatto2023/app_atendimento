import 'dart:async';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';


class AppDatabase {
static const _dbName = 'atendimentos.db';
static const _dbVersion = 1;
static Database? _instance;


AppDatabase._();
static final AppDatabase instance = AppDatabase._();


Future<Database> get database async {
if (_instance != null) return _instance!;
_instance = await _initDB();
return _instance!;
}


Future<Database> _initDB() async {
final documentsDirectory = await getApplicationDocumentsDirectory();
final path = join(documentsDirectory.path, _dbName);
return await openDatabase(
path,
version: _dbVersion,
onCreate: _onCreate,
);
}


FutureOr<void> _onCreate(Database db, int version) async {
await db.execute('''
CREATE TABLE attendances (
id INTEGER PRIMARY KEY AUTOINCREMENT,
title TEXT NOT NULL,
description TEXT NOT NULL,
imagePath TEXT,
status TEXT NOT NULL,
isActive INTEGER NOT NULL,
createdAt TEXT NOT NULL,
updatedAt TEXT
)
''');
}
}
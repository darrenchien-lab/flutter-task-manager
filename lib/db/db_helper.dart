import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../models/task.dart';

class DBHelper {
  static Database? _db;
  static const int _version = 1;
  static const String _tableName = 'tasks';

  // Ensure the database is initialized only once
  static Future<void> initDb() async {
    if (_db != null) {
      debugPrint('DB already initialized');
      return;
    }
    try {
      String path = '${await getDatabasesPath()}task.db';
      debugPrint('DB path: $path');
      _db = await openDatabase(path, version: _version, onCreate: (Database db, int version) async {
        debugPrint('Creating new DB');
        await db.execute('CREATE TABLE $_tableName ('
            'id INTEGER PRIMARY KEY AUTOINCREMENT, '
            'title STRING, note TEXT, date STRING, '
            'startTime STRING, endTime STRING, '
            'remind INTEGER, repeat STRING, '
            'color INTEGER, '
            'isCompleted INTEGER)');
      });
      print('DB Created');
    } catch (e) {
      print("Error initializing DB: $e");
    }
  }

  // Helper function to ensure database is initialized
  static Future<void> _ensureDbInitialized() async {
    if (_db == null) {
      await initDb();
    }
  }

  // Insert task into DB
  static Future<int> insert(Task? task) async {
    await _ensureDbInitialized();
    if (task == null) {
      print("Task is null, cannot insert");
      return -1; // Return error if task is null
    }
    print('Inserting task: ${task.toJson()}');
    try {
      return await _db!.insert(_tableName, task.toJson());
    } catch (e) {
      print('Error inserting task: $e');
      return -1;
    }
  }

  // Delete task from DB
  static Future<int> delete(Task task) async {
    await _ensureDbInitialized();
    try {
      return await _db!.delete(
        _tableName,
        where: 'id = ?',
        whereArgs: [task.id],
      );
    } catch (e) {
      print("Error deleting task: $e");
      return -1;
    }
  }

  // Delete all tasks from DB
  static Future<int> deleteAll() async {
    await _ensureDbInitialized();
    try {
      return await _db!.delete(_tableName);
    } catch (e) {
      print("Error deleting all tasks: $e");
      return -1;
    }
  }

  // Query all tasks from DB
  static Future<List<Map<String, dynamic>>> query() async {
    await _ensureDbInitialized();
    try {
      return await _db!.query(_tableName);
    } catch (e) {
      print("Error querying database: $e");
      return [];
    }
  }

  // Update task status to completed
  static Future<int> update(int id) async {
    await _ensureDbInitialized();
    try {
      return await _db!.rawUpdate(''' 
        UPDATE $_tableName 
        SET isCompleted = ? 
        WHERE id = ? 
      ''', [1, id]);
    } catch (e) {
      print("Error updating task: $e");
      return -1;
    }
  }

  // Close the database
  static Future<void> closeDb() async {
    if (_db != null) {
      await _db!.close();
      _db = null;
      print("Database closed");
    }
  }
}

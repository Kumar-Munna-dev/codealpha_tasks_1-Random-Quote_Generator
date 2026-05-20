import 'package:codealpha_random_quote_generator/data_handler/api_helper.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._instance();
  static Database? _quoteDatabase;
  final String table = 'favoriteTB';

  DatabaseHelper._instance();

  /// DATABASE GETTER
  Future<Database> get db async {
    _quoteDatabase ??= await initDb();
    return _quoteDatabase!;
  }

  /// INIT DATABASE
  Future<Database> initDb() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'quoteDatabase.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  /// CREATE TABLE
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $table (
        id     INTEGER PRIMARY KEY AUTOINCREMENT,
        quote  TEXT,
        author TEXT
      )
    ''');
  }

  /// INSERT QUOTE
  Future<int> insertQuote(Quotes quoteData) async {
    try {
      final dbClient = await db;

      final existing = await dbClient.query(
        table,
        where: 'quote = ?',
        whereArgs: [quoteData.quote],
        limit: 1,
      );

      if (existing.isNotEmpty) return existing.first['id'] as int;

      return await dbClient.insert(table, quoteData.toMap());
    } catch (e) {
      debugPrint('insertQuote error: $e');
      return -1;
    }
  }

  /// GET ALL QUOTES
  Future<List<Quotes>> queryAllQuote() async {
    try {
      final dbClient = await db;
      final maps = await dbClient.query(table);
      return maps.map((e) => Quotes.fromJson(e)).toList();
    } catch (e) {
      debugPrint('queryAllQuote error: $e');
      return [];
    }
  }

  /// DELETE QUOTE
  Future<int> deleteQuote(int id) async {
    try {
      final dbClient = await db;
      return await dbClient.delete(
        table,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      debugPrint('deleteQuote error: $e');
      return 0;
    }
  }
}
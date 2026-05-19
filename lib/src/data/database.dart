import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class StoreDatabase {
  final Database _sqlite;
  Database get sqlite => _sqlite;

  StoreDatabase(String path) : _sqlite = sqlite3.open(path) {
    _createTables();
  }

  factory StoreDatabase.inApp() {
    final path = p.join(Directory.current.path, 'furniture_store.db');
    return StoreDatabase(path);
  }

  void _createTables() {
    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS roles(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL UNIQUE
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id TEXT PRIMARY KEY,
        role_id TEXT NOT NULL,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        phone TEXT,
        FOREIGN KEY (role_id) REFERENCES roles(id)
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS categories(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL UNIQUE,
        description TEXT
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS products(
        id TEXT PRIMARY KEY,
        category_id TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT,
        price REAL NOT NULL,
        stock_quantity INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (category_id) REFERENCES categories(id)
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS cart_items(
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        product_id TEXT NOT NULL,
        quantity INTEGER NOT NULL DEFAULT 1,
        added_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES users(id),
        FOREIGN KEY (product_id) REFERENCES products(id)
      );
    ''');
  }

  void close() => sqlite.dispose();
}
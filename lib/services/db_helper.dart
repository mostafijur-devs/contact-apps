// lib/utils/db_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io'; // For Directory

class DbHelper {
  static Database? _database;
  // Singleton instance
  static final DbHelper instance = DbHelper._privateConstructor();

  DbHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    // Initialize the DB if it's null
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'my_multi_db_app.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // This method is called once when the database is created
  Future _onCreate(Database db, int version) async {
    // 🗄️ Table 1: Products
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        price REAL NOT NULL,
        stock INTEGER NOT NULL
      )
    ''');
    print("Table 'products' created.");

    // 🗄️ Table 2: Customers
    await db.execute('''
      CREATE TABLE customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        phone TEXT
      )
    ''');
    print("Table 'customers' created.");

    // 🗄️ Table 3: Orders (linking to customers)
    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        customer_id INTEGER NOT NULL,
        order_date TEXT NOT NULL,
        total_amount REAL NOT NULL,
        FOREIGN KEY (customer_id) REFERENCES customers (id) ON DELETE CASCADE
      )
    ''');
    print("Table 'orders' created.");

    // 🗄️ Table 4: Order Items (linking to orders and products)
    await db.execute('''
      CREATE TABLE order_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_id INTEGER NOT NULL,
        product_id INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        price_at_purchase REAL NOT NULL,
        FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE,
        FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
      )
    ''');
    print("Table 'order_items' created.");
  }

  // Generic CRUD Operations
  Future<int> insert(String table, Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> queryAllRows(String table) async {
    Database db = await instance.database;
    return await db.query(table);
  }

  Future<List<Map<String, dynamic>>> queryRowsWhere(String table, String whereClause, List<dynamic> whereArgs) async {
    Database db = await instance.database;
    return await db.query(table, where: whereClause, whereArgs: whereArgs);
  }

  Future<int> update(String table, Map<String, dynamic> row, String whereColumn, dynamic whereValue) async {
    Database db = await instance.database;
    return await db.update(table, row, where: '$whereColumn = ?', whereArgs: [whereValue]);
  }

  Future<int> delete(String table, String whereColumn, dynamic whereValue) async {
    Database db = await instance.database;
    return await db.delete(table, where: '$whereColumn = ?', whereArgs: [whereValue]);
  }

// You can add more complex join queries here as needed, e.g.:
// Future<List<Map<String, dynamic>>> getOrderDetails(int orderId) async {
//   Database db = await instance.database;
//   return await db.rawQuery('''
//     SELECT
//       oi.id as order_item_id, p.name as product_name, oi.quantity, oi.price_at_purchase
//     FROM
//       order_items oi
//     JOIN
//       products p ON oi.product_id = p.id
//     WHERE
//       oi.order_id = ?
//   ''', [orderId]);
// }
}
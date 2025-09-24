// import '../models/order.dart';
// import '../services/db_helper.dart';
//
// class OrderRepository {
//   final String _tableName = 'orders';
//
//   Future<int> insertOrder(Order order) async {
//     return await DbHelper.instance.insert(_tableName, order.toMap());
//   }
//
//   Future<List<Order>> getAllOrders() async {
//     final List<Map<String, dynamic>> maps = await DbHelper.instance.queryAllRows(_tableName);
//     return List.generate(maps.length, (i) {
//       return Order.fromMap(maps[i]);
//     });
//   }
//
//   Future<Order?> getOrderById(int id) async {
//     final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'id = ?', [id]);
//     if (maps.isNotEmpty) {
//       return Order.fromMap(maps.first);
//     }
//     return null;
//   }
//
//   Future<int> updateOrder(Order order) async {
//     return await DbHelper.instance.update(_tableName, order.toMap(), 'id', order.id);
//   }
//
//   Future<int> deleteOrder(int id) async {
//     return await DbHelper.instance.delete(_tableName, 'id', id);
//   }
//
//   // Example: Get orders for a specific customer
//   Future<List<Order>> getOrdersByCustomerId(int customerId) async {
//     final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'customer_id = ?', [customerId]);
//     return List.generate(maps.length, (i) => Order.fromMap(maps[i]));
//   }
// }
// lib/repositories/order_repository.dart
import 'package:sqflite/sqflite.dart';

import '../models/order.dart';
import '../services/db_helper.dart';

class OrderRepository {
  final String _tableName = 'orders';

  Future<int> insertOrder(Order order) async {
    return await DbHelper.instance.insert(_tableName, order.toMap());
  }

  Future<List<Order>> getAllOrders() async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryAllRows(_tableName);
    return List.generate(maps.length, (i) {
      return Order.fromMap(maps[i]);
    });
  }

  Future<Order?> getOrderById(int id) async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'id = ?', [id]);
    if (maps.isNotEmpty) {
      return Order.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateOrder(Order order) async {
    return await DbHelper.instance.update(_tableName, order.toMap(), 'id', order.id);
  }

  Future<int> deleteOrder(int id) async {
    return await DbHelper.instance.delete(_tableName, 'id', id);
  }

  // Example: Get orders with customer names (using JOIN)
  Future<List<Map<String, dynamic>>> getOrdersWithCustomerNames() async {
    final Database db = await DbHelper.instance.database;
    return await db.rawQuery('''
      SELECT
        o.id, o.order_date, o.total_amount, c.name AS customer_name, c.id AS customer_id
      FROM
        orders o
      JOIN
        customers c ON o.customer_id = c.id
      ORDER BY o.order_date DESC
    ''');
  }
}
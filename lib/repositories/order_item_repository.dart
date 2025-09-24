// import '../models/order_item.dart';
// import '../services/db_helper.dart';
//
// class OrderItemRepository {
//   final String _tableName = 'order_items';
//
//   Future<int> insertOrderItem(OrderItem orderItem) async {
//     return await DbHelper.instance.insert(_tableName, orderItem.toMap());
//   }
//
//   Future<List<OrderItem>> getAllOrderItems() async {
//     final List<Map<String, dynamic>> maps = await DbHelper.instance.queryAllRows(_tableName);
//     return List.generate(maps.length, (i) {
//       return OrderItem.fromMap(maps[i]);
//     });
//   }
//
//   Future<OrderItem?> getOrderItemById(int id) async {
//     final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'id = ?', [id]);
//     if (maps.isNotEmpty) {
//       return OrderItem.fromMap(maps.first);
//     }
//     return null;
//   }
//
//   Future<int> updateOrderItem(OrderItem orderItem) async {
//     return await DbHelper.instance.update(_tableName, orderItem.toMap(), 'id', orderItem.id);
//   }
//
//   Future<int> deleteOrderItem(int id) async {
//     return await DbHelper.instance.delete(_tableName, 'id', id);
//   }
//
//   // Example: Get order items for a specific order
//   Future<List<OrderItem>> getOrderItemsByOrderId(int orderId) async {
//     final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'order_id = ?', [orderId]);
//     return List.generate(maps.length, (i) => OrderItem.fromMap(maps[i]));
//   }
// }
// lib/repositories/order_item_repository.dart

import 'package:sqflite/sqflite.dart';

import '../models/order_item.dart';
import '../services/db_helper.dart';

class OrderItemRepository {
  final String _tableName = 'order_items';

  Future<int> insertOrderItem(OrderItem orderItem) async {
    return await DbHelper.instance.insert(_tableName, orderItem.toMap());
  }

  Future<List<OrderItem>> getAllOrderItems() async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryAllRows(_tableName);
    return List.generate(maps.length, (i) {
      return OrderItem.fromMap(maps[i]);
    });
  }

  Future<OrderItem?> getOrderItemById(int id) async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'id = ?', [id]);
    if (maps.isNotEmpty) {
      return OrderItem.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateOrderItem(OrderItem orderItem) async {
    return await DbHelper.instance.update(_tableName, orderItem.toMap(), 'id', orderItem.id);
  }

  Future<int> deleteOrderItem(int id) async {
    return await DbHelper.instance.delete(_tableName, 'id', id);
  }

  // Get all order items for a specific order ID, potentially with product details
  Future<List<Map<String, dynamic>>> getOrderItemsWithProductDetails(int orderId) async {
    final Database db = await DbHelper.instance.database;
    return await db.rawQuery('''
      SELECT
        oi.id AS order_item_id, oi.order_id, oi.product_id, oi.quantity, oi.price_at_purchase,
        p.name AS product_name, p.description AS product_description, p.price AS current_product_price
      FROM
        order_items oi
      JOIN
        products p ON oi.product_id = p.id
      WHERE
        oi.order_id = ?
    ''', [orderId]);
  }
}
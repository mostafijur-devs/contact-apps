//
// import 'package:flutter/foundation.dart';
// import '../models/order_item.dart';
// import '../repositories/order_item_repository.dart';
//
// class OrderItemProvider with ChangeNotifier {
//   final OrderItemRepository _orderItemRepository = OrderItemRepository();
//   List<OrderItem> _orderItems = [];
//   bool _isLoading = false;
//
//   List<OrderItem> get orderItems => _orderItems;
//   bool get isLoading => _isLoading;
//
//   OrderItemProvider() {
//     fetchOrderItems();
//   }
//
//   Future<void> fetchOrderItems() async {
//     _isLoading = true;
//     notifyListeners();
//     _orderItems = await _orderItemRepository.getAllOrderItems();
//     _isLoading = false;
//     notifyListeners();
//   }
//
//   Future<void> addOrderItem(OrderItem orderItem) async {
//     final id = await _orderItemRepository.insertOrderItem(orderItem);
//     if (id > 0) {
//       orderItem.id = id;
//       _orderItems.add(orderItem);
//       notifyListeners();
//     }
//   }
//
//   Future<void> updateOrderItem(OrderItem orderItem) async {
//     final rowsAffected = await _orderItemRepository.updateOrderItem(orderItem);
//     if (rowsAffected > 0) {
//       int index = _orderItems.indexWhere((oi) => oi.id == orderItem.id);
//       if (index != -1) {
//         _orderItems[index] = orderItem;
//         notifyListeners();
//       }
//     }
//   }
//
//   Future<void> deleteOrderItem(int id) async {
//     final rowsAffected = await _orderItemRepository.deleteOrderItem(id);
//     if (rowsAffected > 0) {
//       _orderItems.removeWhere((orderItem) => orderItem.id == id);
//       notifyListeners();
//     }
//   }
//
//   // Example: Fetch order items for a specific order ID
//   Future<List<OrderItem>> fetchOrderItemsByOrderId(int orderId) async {
//     _isLoading = true;
//     notifyListeners();
//     final items = await _orderItemRepository.getOrderItemsByOrderId(orderId);
//     _isLoading = false;
//     // Note: This won't update the _orderItems list for the whole provider,
//     // as it's a specific filtered query. You might return it directly
//     // or have a separate state for filtered lists.
//     notifyListeners();
//     return items;
//   }
// }
// lib/providers/order_item_provider.dart
import 'package:flutter/foundation.dart';

import '../models/order_item.dart';
import '../repositories/order_item_repository.dart';

// Temporary model to combine OrderItem with Product details for display
class OrderItemWithProductDetails {
  final int orderItemId;
  final int orderId;
  final int productId;
  final int quantity;
  final double priceAtPurchase;
  final String productName;
  final String? productDescription;
  final double? currentProductPrice; // Current price from product table

  OrderItemWithProductDetails({
    required this.orderItemId,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.priceAtPurchase,
    required this.productName,
    this.productDescription,
    this.currentProductPrice,
  });
}

class OrderItemProvider with ChangeNotifier {
  final OrderItemRepository _orderItemRepository = OrderItemRepository();
  List<OrderItemWithProductDetails> _currentOrderItemsDetails = [];
  bool _isLoading = false;

  List<OrderItemWithProductDetails> get currentOrderItemsDetails => _currentOrderItemsDetails;
  bool get isLoading => _isLoading;

  // This provider will primarily load items for a specific order on demand
  Future<void> fetchOrderItemsForOrder(int orderId) async {
    _isLoading = true;
    notifyListeners();
    final List<Map<String, dynamic>> maps = await _orderItemRepository.getOrderItemsWithProductDetails(orderId);
    _currentOrderItemsDetails = maps.map((map) {
      return OrderItemWithProductDetails(
        orderItemId: map['order_item_id'],
        orderId: map['order_id'],
        productId: map['product_id'],
        quantity: map['quantity'],
        priceAtPurchase: map['price_at_purchase'],
        productName: map['product_name'],
        productDescription: map['product_description'],
        currentProductPrice: map['current_product_price'],
      );
    }).toList();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addOrderItem(OrderItem orderItem) async {
    final id = await _orderItemRepository.insertOrderItem(orderItem);
    if (id > 0) {
      // If adding an item, re-fetch for the current order view
      await fetchOrderItemsForOrder(orderItem.orderId);
    }
  }

  Future<void> updateOrderItem(OrderItem orderItem) async {
    final rowsAffected = await _orderItemRepository.updateOrderItem(orderItem);
    if (rowsAffected > 0) {
      await fetchOrderItemsForOrder(orderItem.orderId);
    }
  }

  Future<void> deleteOrderItem(int id, int orderId) async {
    final rowsAffected = await _orderItemRepository.deleteOrderItem(id);
    if (rowsAffected > 0) {
      await fetchOrderItemsForOrder(orderId);
    }
  }
}
//
//
// import 'package:flutter/foundation.dart';
// import '../models/order.dart';
// import '../repositories/order_repository.dart';
//
// class OrderProvider with ChangeNotifier {
//   final OrderRepository _orderRepository = OrderRepository();
//   List<Order> _orders = [];
//   bool _isLoading = false;
//
//   List<Order> get orders => _orders;
//   bool get isLoading => _isLoading;
//
//   OrderProvider() {
//     fetchOrders();
//   }
//
//   Future<void> fetchOrders() async {
//     _isLoading = true;
//     notifyListeners();
//     _orders = await _orderRepository.getAllOrders();
//     _isLoading = false;
//     notifyListeners();
//   }
//
//   Future<void> addOrder(Order order) async {
//     final id = await _orderRepository.insertOrder(order);
//     if (id > 0) {
//       order.id = id;
//       _orders.add(order);
//       notifyListeners();
//     }
//   }
//
//   Future<void> updateOrder(Order order) async {
//     final rowsAffected = await _orderRepository.updateOrder(order);
//     if (rowsAffected > 0) {
//       int index = _orders.indexWhere((o) => o.id == order.id);
//       if (index != -1) {
//         _orders[index] = order;
//         notifyListeners();
//       }
//     }
//   }
//
//   Future<void> deleteOrder(int id) async {
//     final rowsAffected = await _orderRepository.deleteOrder(id);
//     if (rowsAffected > 0) {
//       _orders.removeWhere((order) => order.id == id);
//       notifyListeners();
//     }
//   }
// }


import 'package:flutter/foundation.dart';

import '../models/order.dart';
import '../repositories/order_repository.dart';

// A temporary model to combine Order and Customer info for display
class OrderWithCustomerName {
  final int id;
  final DateTime orderDate;
  final double totalAmount;
  final int customerId;
  final String customerName;

  OrderWithCustomerName({
    required this.id,
    required this.orderDate,
    required this.totalAmount,
    required this.customerId,
    required this.customerName,
  });
}

class OrderProvider with ChangeNotifier {
  final OrderRepository _orderRepository = OrderRepository();
  List<OrderWithCustomerName> _ordersWithCustomerNames = [];
  bool _isLoading = false;

  List<OrderWithCustomerName> get ordersWithCustomerNames => _ordersWithCustomerNames;
  bool get isLoading => _isLoading;

  OrderProvider() {
    fetchOrdersWithCustomerNames();
  }

  Future<void> fetchOrdersWithCustomerNames() async {
    _isLoading = true;
    notifyListeners();
    final List<Map<String, dynamic>> maps = await _orderRepository.getOrdersWithCustomerNames();
    _ordersWithCustomerNames = maps.map((map) {
      return OrderWithCustomerName(
        id: map['id'],
        orderDate: DateTime.parse(map['order_date']),
        totalAmount: map['total_amount'],
        customerId: map['customer_id'],
        customerName: map['customer_name'],
      );
    }).toList();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addOrder(Order order) async {
    final id = await _orderRepository.insertOrder(order);
    if (id > 0) {
      order.id = id;
      // Re-fetch all orders to ensure the list is up-to-date with customer name
      await fetchOrdersWithCustomerNames();
    }
  }

  Future<void> updateOrder(Order order) async {
    final rowsAffected = await _orderRepository.updateOrder(order);
    if (rowsAffected > 0) {
      await fetchOrdersWithCustomerNames(); // Re-fetch to update the view
    }
  }

  Future<void> deleteOrder(int id) async {
    final rowsAffected = await _orderRepository.deleteOrder(id);
    if (rowsAffected > 0) {
      _ordersWithCustomerNames.removeWhere((order) => order.id == id);
      notifyListeners();
      // Alternatively, re-fetch: await fetchOrdersWithCustomerNames();
    }
  }
}
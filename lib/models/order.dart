// lib/models/order.dart
class Order {
  int? id;
  int customerId;
  DateTime orderDate;
  double totalAmount;

  Order({
    this.id,
    required this.customerId,
    required this.orderDate,
    required this.totalAmount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer_id': customerId,
      'order_date': orderDate.toIso8601String(), // Store DateTime as String
      'total_amount': totalAmount,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'],
      customerId: map['customer_id'],
      orderDate: DateTime.parse(map['order_date']), // Parse String back to DateTime
      totalAmount: map['total_amount'],
    );
  }
}
// lib/models/customer.dart
class Customer {
  int? id;
  String name;
  String? email;
  String? phone;

  Customer({this.id, required this.name, this.email, this.phone});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
    };
  }

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
    );
  }
}
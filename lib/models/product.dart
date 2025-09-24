// lib/models/product.dart
class Product {
  int? id;
  String name;
  String? description;
  double price;
  int stock;

  Product({
    this.id,
    required this.name,
    this.description,
    required this.price,
    required this.stock,
  });

  // Convert a Product object into a Map. Keys must match DB columns.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
    };
  }

  // Create a Product object from a Map (DB row).
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      price: map['price'],
      stock: map['stock'],
    );
  }
}
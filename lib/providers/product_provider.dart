import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../repositories/product_repository.dart';

class ProductProvider with ChangeNotifier {
  final ProductRepository _productRepository = ProductRepository();
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  ProductProvider() {
    fetchProducts(); // Load data when provider is created
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners(); // Notify listeners that loading has started
    _products = await _productRepository.getAllProducts();
    _isLoading = false;
    notifyListeners(); // Notify listeners that data is loaded
  }

  Future<void> addProduct(Product product) async {
    final id = await _productRepository.insertProduct(product);
    if (id > 0) {
      product.id = id; // Assign the generated ID
      _products.add(product);
      notifyListeners();
    }
  }

  Future<void> updateProduct(Product product) async {
    final rowsAffected = await _productRepository.updateProduct(product);
    if (rowsAffected > 0) {
      int index = _products.indexWhere((p) => p.id == product.id);
      if (index != -1) {
        _products[index] = product;
        notifyListeners();
      }
    }
  }

  Future<void> deleteProduct(int id) async {
    final rowsAffected = await _productRepository.deleteProduct(id);
    if (rowsAffected > 0) {
      _products.removeWhere((product) => product.id == id);
      notifyListeners();
    }
  }
}
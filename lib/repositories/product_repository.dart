// lib/repositories/product_repository.dart
import '../models/product.dart';
import '../services/db_helper.dart';

class ProductRepository {
  final String _tableName = 'products';

  Future<int> insertProduct(Product product) async {
    return await DbHelper.instance.insert(_tableName, product.toMap());
  }

  Future<List<Product>> getAllProducts() async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryAllRows(_tableName);
    return List.generate(maps.length, (i) {
      return Product.fromMap(maps[i]);
    });
  }

  Future<Product?> getProductById(int id) async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'id = ?', [id]);
    if (maps.isNotEmpty) {
      return Product.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateProduct(Product product) async {
    return await DbHelper.instance.update(_tableName, product.toMap(), 'id', product.id);
  }

  Future<int> deleteProduct(int id) async {
    return await DbHelper.instance.delete(_tableName, 'id', id);
  }
}
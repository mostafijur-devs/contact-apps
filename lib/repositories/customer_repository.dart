
import '../models/customer.dart';
import '../services/db_helper.dart';

class CustomerRepository {
  final String _tableName = 'customers';

  Future<int> insertCustomer(Customer customer) async {
    return await DbHelper.instance.insert(_tableName, customer.toMap());
  }

  Future<List<Customer>> getAllCustomers() async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryAllRows(_tableName);
    return List.generate(maps.length, (i) {
      return Customer.fromMap(maps[i]);
    });
  }

  Future<Customer?> getCustomerById(int id) async {
    final List<Map<String, dynamic>> maps = await DbHelper.instance.queryRowsWhere(_tableName, 'id = ?', [id]);
    if (maps.isNotEmpty) {
      return Customer.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateCustomer(Customer customer) async {
    return await DbHelper.instance.update(_tableName, customer.toMap(), 'id', customer.id);
  }

  Future<int> deleteCustomer(int id) async {
    return await DbHelper.instance.delete(_tableName, 'id', id);
  }
}
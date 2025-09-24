import 'package:flutter/foundation.dart';

import '../models/customer.dart';
import '../repositories/customer_repository.dart';

class CustomerProvider with ChangeNotifier {
  final CustomerRepository _customerRepository = CustomerRepository();
  List<Customer> _customers = [];
  bool _isLoading = false;

  List<Customer> get customers => _customers;
  bool get isLoading => _isLoading;

  CustomerProvider() {
    fetchCustomers();
  }

  Future<void> fetchCustomers() async {
    _isLoading = true;
    notifyListeners();
    _customers = await _customerRepository.getAllCustomers();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCustomer(Customer customer) async {
    final id = await _customerRepository.insertCustomer(customer);
    if (id > 0) {
      customer.id = id;
      _customers.add(customer);
      notifyListeners();
    }
  }

  Future<void> updateCustomer(Customer customer) async {
    final rowsAffected = await _customerRepository.updateCustomer(customer);
    if (rowsAffected > 0) {
      int index = _customers.indexWhere((c) => c.id == customer.id);
      if (index != -1) {
        _customers[index] = customer;
        notifyListeners();
      }
    }
  }

  Future<void> deleteCustomer(int id) async {
    final rowsAffected = await _customerRepository.deleteCustomer(id);
    if (rowsAffected > 0) {
      _customers.removeWhere((customer) => customer.id == id);
      notifyListeners();
    }
  }
}
// lib/screens/order_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/customer.dart';
import '../models/order.dart';
import '../providers/odrer_provider.dart';

class OrderDetailScreen extends StatefulWidget {
  final Order? order;
  final List<Customer> availableCustomers; // Pass list of customers to select from

  const OrderDetailScreen({super.key, this.order, required this.availableCustomers});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _totalAmountController;
  Customer? _selectedCustomer;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _totalAmountController = TextEditingController(text: widget.order?.totalAmount.toString() ?? '');
    _selectedCustomer = widget.order == null
        ? (widget.availableCustomers.isNotEmpty ? widget.availableCustomers.first : null)
        : widget.availableCustomers.firstWhere(
          (customer) => customer.id == widget.order!.customerId,
      orElse: () => widget.availableCustomers.isNotEmpty ? widget.availableCustomers.first : null as Customer, // Fallback if customer not found
    );
    _selectedDate = widget.order?.orderDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _totalAmountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveOrder() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (_selectedCustomer == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a customer.')),
        );
        return;
      }

      final newOrder = Order(
        id: widget.order?.id,
        customerId: _selectedCustomer!.id!,
        orderDate: _selectedDate ?? DateTime.now(),
        totalAmount: double.parse(_totalAmountController.text),
      );

      if (widget.order == null) {
        Provider.of<OrderProvider>(context, listen: false).addOrder(newOrder);
      } else {
        Provider.of<OrderProvider>(context, listen: false).updateOrder(newOrder);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.order == null ? 'Create Order' : 'Edit Order'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<Customer>(
                value: _selectedCustomer,
                decoration: const InputDecoration(labelText: 'Select Customer'),
                items: widget.availableCustomers.map((customer) {
                  return DropdownMenuItem<Customer>(
                    value: customer,
                    child: Text(customer.name),
                  );
                }).toList(),
                onChanged: (Customer? newValue) {
                  setState(() {
                    _selectedCustomer = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a customer';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text('Order Date: ${_selectedDate?.toLocal().toIso8601String().split('T')[0] ?? 'Select Date'}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),
              TextFormField(
                controller: _totalAmountController,
                decoration: const InputDecoration(labelText: 'Total Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty || double.tryParse(value) == null) {
                    return 'Please enter a valid amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveOrder,
                child: Text(widget.order == null ? 'Create Order' : 'Update Order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
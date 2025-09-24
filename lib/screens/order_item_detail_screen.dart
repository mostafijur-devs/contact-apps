// lib/screens/order_item_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/order_item.dart';
import '../models/product.dart';
import '../providers/order_item_provider.dart';

class OrderItemDetailScreen extends StatefulWidget {
  final OrderItem? orderItem;
  final int orderId; // The ID of the parent order
  final List<Product> availableProducts; // Products to choose from

  const OrderItemDetailScreen({
    super.key,
    this.orderItem,
    required this.orderId,
    required this.availableProducts,
  });

  @override
  State<OrderItemDetailScreen> createState() => _OrderItemDetailScreenState();
}

class _OrderItemDetailScreenState extends State<OrderItemDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _quantityController;
  late TextEditingController _priceAtPurchaseController;
  Product? _selectedProduct;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController(text: widget.orderItem?.quantity.toString() ?? '1');
    _priceAtPurchaseController = TextEditingController(text: widget.orderItem?.priceAtPurchase.toString() ?? '');

    if (widget.orderItem == null) {
      // For a new item, pre-select the first product if available, and set its price
      if (widget.availableProducts.isNotEmpty) {
        _selectedProduct = widget.availableProducts.first;
        _priceAtPurchaseController.text = _selectedProduct!.price.toString();
      }
    } else {
      // For existing item, find the selected product
      _selectedProduct = widget.availableProducts.firstWhere(
            (product) => product.id == widget.orderItem!.productId,
        orElse: () => widget.availableProducts.isNotEmpty ? widget.availableProducts.first : null as Product,
      );
    }
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _priceAtPurchaseController.dispose();
    super.dispose();
  }

  void _saveOrderItem() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (_selectedProduct == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a product.')),
        );
        return;
      }

      final newOrderItem = OrderItem(
        id: widget.orderItem?.id,
        orderId: widget.orderId, // Crucial: associate with the parent order
        productId: _selectedProduct!.id!,
        quantity: int.parse(_quantityController.text),
        priceAtPurchase: double.parse(_priceAtPurchaseController.text),
      );

      if (widget.orderItem == null) {
        Provider.of<OrderItemProvider>(context, listen: false).addOrderItem(newOrderItem);
      } else {
        Provider.of<OrderItemProvider>(context, listen: false).updateOrderItem(newOrderItem);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.orderItem == null ? 'Add Order Item' : 'Edit Order Item'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<Product>(
                value: _selectedProduct,
                decoration: const InputDecoration(labelText: 'Select Product'),
                items: widget.availableProducts.map((product) {
                  return DropdownMenuItem<Product>(
                    value: product,
                    child: Text('${product.name} (\$${product.price.toStringAsFixed(2)})'),
                  );
                }).toList(),
                onChanged: (Product? newValue) {
                  setState(() {
                    _selectedProduct = newValue;
                    // Auto-fill price at purchase with current product price
                    if (newValue != null) {
                      _priceAtPurchaseController.text = newValue.price.toString();
                    }
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a product';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(labelText: 'Quantity'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty || int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Please enter a valid quantity';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _priceAtPurchaseController,
                decoration: const InputDecoration(labelText: 'Price at Purchase'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty || double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Please enter a valid price';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveOrderItem,
                child: Text(widget.orderItem == null ? 'Add Item' : 'Update Item'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
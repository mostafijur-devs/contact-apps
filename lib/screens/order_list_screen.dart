// lib/screens/order_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/customer.dart';
import '../models/order.dart';
import '../providers/customer_provider.dart';
import '../providers/odrer_provider.dart';
import 'order_detail_screen.dart';
import 'order_item_list_screen.dart'; // To view order items

class OrderListScreen extends StatelessWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_shopping_cart),
            onPressed: () {
              // Navigate to Add Order screen
              _navigateToAddOrder(context);
            },
          ),
        ],
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, child) {
          if (orderProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (orderProvider.ordersWithCustomerNames.isEmpty) {
            return const Center(child: Text('No orders found. Create one!'));
          } else {
            return ListView.builder(
              itemCount: orderProvider.ordersWithCustomerNames.length,
              itemBuilder: (context, index) {
                final order = orderProvider.ordersWithCustomerNames[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text('Order #${order.id} - ${order.customerName}'),
                    subtitle: Text('Date: ${order.orderDate.toLocal().toIso8601String().split('T')[0]}\nTotal: \$${order.totalAmount.toStringAsFixed(2)}'),
                    isThreeLine: true,
                    onTap: () {
                      // Navigate to view order items for this order
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => OrderItemListScreen(orderId: order.id, customerName: order.customerName),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () {
                            // Navigate to edit order screen
                            _navigateToEditOrder(context, order);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            _confirmDelete(context, order);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }

  void _navigateToAddOrder(BuildContext context) async {
    final customerProvider = Provider.of<CustomerProvider>(context, listen: false);
    await customerProvider.fetchCustomers(); // Ensure customers are loaded
    final List<Customer> customers = customerProvider.customers;

    if (customers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one customer before creating an order.')),
      );
      return;
    }

    // Pass customers to OrderDetailScreen to select one
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OrderDetailScreen(order: null, availableCustomers: customers),
      ),
    );
  }

  void _navigateToEditOrder(BuildContext context, OrderWithCustomerName orderWithCustomerName) async {
    final customerProvider = Provider.of<CustomerProvider>(context, listen: false);
    await customerProvider.fetchCustomers(); // Ensure customers are loaded
    final List<Customer> customers = customerProvider.customers;

    // Convert OrderWithCustomerName back to Order for the detail screen
    final order = Order(
      id: orderWithCustomerName.id,
      customerId: orderWithCustomerName.customerId,
      orderDate: orderWithCustomerName.orderDate,
      totalAmount: orderWithCustomerName.totalAmount,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OrderDetailScreen(order: order, availableCustomers: customers),
      ),
    );
  }


  void _confirmDelete(BuildContext context, OrderWithCustomerName order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text('Are you sure you want to delete Order #${order.id} from ${order.customerName}? This will also delete all associated order items.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<OrderProvider>(context, listen: false).deleteOrder(order.id);
              Navigator.of(ctx).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
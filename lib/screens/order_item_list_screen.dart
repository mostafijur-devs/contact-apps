// lib/screens/order_item_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/order_item.dart';
import '../models/product.dart';
import '../providers/order_item_provider.dart';
import '../providers/product_provider.dart';
import 'order_item_detail_screen.dart';

class OrderItemListScreen extends StatefulWidget {
  final int? orderId;
  final String? customerName;

  const OrderItemListScreen({super.key, required this.orderId, this.customerName});

  @override
  State<OrderItemListScreen> createState() => _OrderItemListScreenState();
}

class _OrderItemListScreenState extends State<OrderItemListScreen> {
  @override
  void initState() {
    super.initState();
    // Load order items for the given order ID when the screen initializes
    if (widget.orderId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Provider.of<OrderItemProvider>(context, listen: false)
            .fetchOrderItemsForOrder(widget.orderId!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${widget.orderId} Items${widget.customerName != null ? ' (${widget.customerName})' : ''}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Navigate to Add Order Item screen
              _navigateToAddOrderItem(context);
            },
          ),
        ],
      ),
      body: Consumer<OrderItemProvider>(
        builder: (context, orderItemProvider, child) {
          if (orderItemProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (orderItemProvider.currentOrderItemsDetails.isEmpty) {
            return const Center(child: Text('No items in this order. Add some!'));
          } else {
            return ListView.builder(
              itemCount: orderItemProvider.currentOrderItemsDetails.length,
              itemBuilder: (context, index) {
                final item = orderItemProvider.currentOrderItemsDetails[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text('${item.productName} (x${item.quantity})'),
                    subtitle: Text('Price at Purchase: \$${item.priceAtPurchase.toStringAsFixed(2)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () {
                            _navigateToEditOrderItem(context, item);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            _confirmDelete(context, item);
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

  void _navigateToAddOrderItem(BuildContext context) async {
    final productProvider = Provider.of<ProductProvider>(context, listen: false);
    await productProvider.fetchProducts(); // Ensure products are loaded
    final List<Product> products = productProvider.products;

    if (products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one product before adding order items.')),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OrderItemDetailScreen(
          orderItem: null,
          orderId: widget.orderId!,
          availableProducts: products,
        ),
      ),
    );
  }

  void _navigateToEditOrderItem(BuildContext context, OrderItemWithProductDetails itemDetails) async {
    final productProvider = Provider.of<ProductProvider>(context, listen: false);
    await productProvider.fetchProducts();
    final List<Product> products = productProvider.products;

    // Reconstruct OrderItem from OrderItemWithProductDetails
    final orderItem = OrderItem(
      id: itemDetails.orderItemId,
      orderId: itemDetails.orderId,
      productId: itemDetails.productId,
      quantity: itemDetails.quantity,
      priceAtPurchase: itemDetails.priceAtPurchase,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OrderItemDetailScreen(
          orderItem: orderItem,
          orderId: widget.orderId!,
          availableProducts: products,
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, OrderItemWithProductDetails item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text('Are you sure you want to remove "${item.productName}" from this order?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Provider.of<OrderItemProvider>(context, listen: false)
                  .deleteOrderItem(item.orderItemId, item.orderId);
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
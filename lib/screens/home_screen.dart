// lib/screens/home_screen.dart (updated)
import 'package:contack_app/screens/product_list_screen.dart';
import 'package:flutter/material.dart';

import 'customer_list_screen.dart';
import 'order_list_screen.dart'; // New import

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Multi-Table App Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const ProductListScreen(),
                  ),
                );
              },
              child: const Text('Manage Products'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const CustomerListScreen(),
                  ),
                );
              },
              child: const Text('Manage Customers'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // New button for Orders
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const OrderListScreen(),
                  ),
                );
              },
              child: const Text('Manage Orders'),
            ),
          ],
        ),
      ),
    );
  }
}

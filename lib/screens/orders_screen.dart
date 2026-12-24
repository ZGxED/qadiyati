import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/shop_order.dart';
import '../providers/shop_provider.dart';
import '../widgets/common.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<ShopProvider>().orders;
    return Scaffold(
      appBar: AppBar(title: const Text('My orders')),
      body: orders.isEmpty
          ? const EmptyState(
              icon: Icons.receipt_long_outlined,
              text: 'You have no orders yet.',
            )
          : SafeArea(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: orders.length,
                itemBuilder: (_, i) => OrderCard(
                  order: orders[i],
                  status: Chip(label: Text(orders[i].status)),
                ),
              ),
            ),
    );
  }
}

/// One order. Customers see the status; admins get a menu to change it.
class OrderCard extends StatelessWidget {
  final ShopOrder order;
  final Widget status;
  final bool showCustomer;

  const OrderCard({
    super.key,
    required this.order,
    required this.status,
    this.showCustomer = false,
  });

  @override
  Widget build(BuildContext context) {
    final date = order.createdAt;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text('${date.day}/${date.month}/${date.year}')),
                status,
              ],
            ),
            if (showCustomer)
              Text('${order.customerName}, ${order.phone}\n${order.address}'),
            const SizedBox(height: 6),
            for (final item in order.items)
              Text('${item.quantity} x ${item.name}'),
            const SizedBox(height: 6),
            Text(
              'Total: ${money(order.total)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('To Gaza families: ${money(order.donation)} (simulated)'),
          ],
        ),
      ),
    );
  }
}

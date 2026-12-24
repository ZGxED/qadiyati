import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/contact_message.dart';
import '../models/product.dart';
import '../models/shop_order.dart';
import '../providers/product_provider.dart';
import '../providers/shop_provider.dart';
import '../sample_data.dart';
import '../services/contact_service.dart';
import '../widgets/common.dart';
import 'orders_screen.dart';
import 'product_form_screen.dart';

/// Admin accounts only. The real protection is in firestore.rules.
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Products'),
              Tab(text: 'Orders'),
              Tab(text: 'Messages'),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(
            children: [_ProductsTab(), _OrdersTab(), _MessagesTab()],
          ),
        ),
      ),
    );
  }
}

class _ProductsTab extends StatelessWidget {
  const _ProductsTab();

  @override
  Widget build(BuildContext context) {
    final data = context.watch<ProductProvider>();

    void edit([Product? product]) => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductFormScreen(product: product)),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: FilledButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Add product'),
            onPressed: data.categories.isEmpty ? null : edit,
          ),
        ),
        if (data.products.isEmpty || data.categories.isEmpty)
          TextButton(
            onPressed: () => trySave(
              context,
              () => data.service.addSamples(sampleCategories, sampleProducts),
            ),
            child: const Text('Load sample products'),
          ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.products.length,
            itemBuilder: (context, i) {
              final product = data.products[i];
              return Card(
                child: ListTile(
                  title: Text(product.name),
                  subtitle: Text(money(product.price)),
                  onTap: () => edit(product),
                  trailing: IconButton(
                    tooltip: 'Delete',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _confirmDelete(context, product),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _confirmDelete(BuildContext context, Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text('Delete ${product.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final service = context.read<ProductProvider>().service;
    await trySave(context, () => service.delete(product.id));
  }
}

class _OrdersTab extends StatefulWidget {
  const _OrdersTab();

  @override
  State<_OrdersTab> createState() => _OrdersTabState();
}

class _OrdersTabState extends State<_OrdersTab> {
  late final _service = context.read<ShopProvider>().service;
  late final _orders = _service.allOrders();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ShopOrder>>(
      stream: _orders,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const EmptyState(
            icon: Icons.cloud_off,
            text: 'Could not load orders.',
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data!.isEmpty) {
          return const EmptyState(
            icon: Icons.receipt_long_outlined,
            text: 'No orders yet.',
          );
        }
        final orders = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: orders.length,
          itemBuilder: (context, i) => OrderCard(
            order: orders[i],
            showCustomer: true,
            status: DropdownButton<String>(
              value: orders[i].status,
              items: [
                for (final status in ShopOrder.statuses)
                  DropdownMenuItem(value: status, child: Text(status)),
              ],
              onChanged: (status) => trySave(
                context,
                () => _service.setStatus(orders[i].id, status!),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MessagesTab extends StatefulWidget {
  const _MessagesTab();

  @override
  State<_MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends State<_MessagesTab> {
  final _messages = ContactService().all();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ContactMessage>>(
      stream: _messages,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const EmptyState(
            icon: Icons.cloud_off,
            text: 'Could not load messages.',
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data!.isEmpty) {
          return const EmptyState(
            icon: Icons.forum_outlined,
            text: 'No messages yet.',
          );
        }
        final messages = snapshot.data!;
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: messages.length,
          itemBuilder: (_, i) => Card(
            child: ListTile(
              title: Text(messages[i].text),
              subtitle: Text('${messages[i].name} - ${messages[i].email}'),
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../providers/shop_provider.dart';
import '../providers/user_provider.dart';
import '../sample_data.dart';
import '../theme.dart';
import 'admin_screen.dart';
import 'contact_screen.dart';
import 'orders_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final shop = context.watch<ShopProvider>();
    final stamps = shop.stamps;
    final text = Theme.of(context).textTheme;

    void open(Widget screen) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(user.profile?.name ?? '', style: text.headlineSmall),
          Text(user.profile?.email ?? ''),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            color: olive,
            child: ListTile(
              textColor: Colors.white,
              iconColor: Colors.white,
              leading: const Icon(Icons.volunteer_activism),
              title: Text('${money(shop.totalDonated)} for Gaza families'),
              subtitle: const Text('From all your orders (simulated)'),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Heritage passport: ${stamps.length} of ${gazaCities.length}',
            style: text.titleMedium,
          ),
          const Text('Order a product from a city to collect its stamp.'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final city in gazaCities)
                Chip(
                  avatar: Icon(
                    stamps.contains(city) ? Icons.verified : Icons.lock_outline,
                    color: stamps.contains(city) ? palestinianRed : Colors.grey,
                  ),
                  label: Text(city),
                ),
            ],
          ),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text('My orders'),
            trailing: Text('${shop.orders.length}'),
            onTap: () => open(const OrdersScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.forum_outlined),
            title: const Text('Contact us'),
            onTap: () => open(const ContactScreen()),
          ),
          if (user.isAdmin)
            ListTile(
              leading: const Icon(Icons.admin_panel_settings_outlined),
              title: const Text('Admin'),
              onTap: () => open(const AdminScreen()),
            ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Log out'),
            onTap: user.service.logout,
          ),
        ],
      ),
    );
  }
}

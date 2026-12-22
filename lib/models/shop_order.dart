import 'package:cloud_firestore/cloud_firestore.dart';

/// A product as it was when it was bought. Later price changes do not affect it.
class OrderItem {
  final String name;
  final double price;
  final int quantity;
  final String city;

  const OrderItem({
    required this.name,
    required this.price,
    required this.quantity,
    required this.city,
  });

  factory OrderItem.fromMap(Map<String, dynamic> data) => OrderItem(
    name: data['name'] ?? '',
    price: (data['price'] ?? 0).toDouble(),
    quantity: data['quantity'] ?? 0,
    city: data['city'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'name': name,
    'price': price,
    'quantity': quantity,
    'city': city,
  };
}

class ShopOrder {
  static const statuses = ['pending', 'shipped', 'delivered'];

  final String id;
  final String customerName;
  final List<OrderItem> items;
  final double total;
  final double donation;
  final String address;
  final String phone;
  final String status;
  final DateTime createdAt;

  const ShopOrder({
    required this.id,
    required this.customerName,
    required this.items,
    required this.total,
    required this.donation,
    required this.address,
    required this.phone,
    required this.status,
    required this.createdAt,
  });

  factory ShopOrder.fromMap(String id, Map<String, dynamic> data) => ShopOrder(
    id: id,
    customerName: data['customerName'] ?? '',
    items: [
      for (final item in data['items'] ?? [])
        OrderItem.fromMap(Map<String, dynamic>.from(item)),
    ],
    total: (data['total'] ?? 0).toDouble(),
    donation: (data['donation'] ?? 0).toDouble(),
    address: data['address'] ?? '',
    phone: data['phone'] ?? '',
    status: data['status'] ?? 'pending',
    // Empty for a moment while the server fills in the real time.
    createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
  );
}

/// Heritage passport: every city the user has ordered from.
Set<String> passportCities(List<ShopOrder> orders) => {
  for (final order in orders)
    for (final item in order.items)
      if (item.city.isNotEmpty) item.city,
};

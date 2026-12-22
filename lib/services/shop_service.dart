import 'package:cloud_firestore/cloud_firestore.dart';

import '../helpers.dart';
import '../models/cart_line.dart';
import '../models/shop_order.dart';

/// Favorites, cart and orders.
class ShopService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _cart(String uid) =>
      _db.collection('users').doc(uid).collection('cart');

  CollectionReference<Map<String, dynamic>> _favorites(String uid) =>
      _db.collection('users').doc(uid).collection('favorites');

  // Favorites

  Stream<Set<String>> favorites(String uid) =>
      _favorites(uid).snapshots().map((s) => {for (final d in s.docs) d.id});

  Future<void> addFavorite(String uid, String productId) => _favorites(
    uid,
  ).doc(productId).set({'addedAt': FieldValue.serverTimestamp()});

  Future<void> removeFavorite(String uid, String productId) =>
      _favorites(uid).doc(productId).delete();

  // Cart: product id -> quantity

  Stream<Map<String, int>> cart(String uid) => _cart(uid).snapshots().map(
    (s) => {for (final d in s.docs) d.id: d.data()['quantity'] as int},
  );

  Future<void> setQuantity(String uid, String productId, int quantity) {
    final doc = _cart(uid).doc(productId);
    return quantity < 1 ? doc.delete() : doc.set({'quantity': quantity});
  }

  // Orders

  /// Creates the order and empties the cart in one batch: both happen or neither.
  Future<void> placeOrder({
    required String uid,
    required String customerName,
    required List<CartLine> lines,
    required String address,
    required String phone,
  }) {
    final total = cartTotal(lines);
    final batch = _db.batch();
    batch.set(_db.collection('orders').doc(), {
      'userId': uid,
      'customerName': customerName,
      'items': [
        for (final line in lines)
          OrderItem(
            name: line.product.name,
            price: line.product.price,
            quantity: line.quantity,
            city: line.product.city,
          ).toMap(),
      ],
      'total': total,
      'donation': donationFor(total),
      'address': address,
      'phone': phone,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
    for (final line in lines) {
      batch.delete(_cart(uid).doc(line.product.id));
    }
    return batch.commit();
  }

  Stream<List<ShopOrder>> myOrders(String uid) =>
      _orders(_db.collection('orders').where('userId', isEqualTo: uid));

  /// Admin only (enforced by firestore.rules).
  Stream<List<ShopOrder>> allOrders() => _orders(_db.collection('orders'));

  Future<void> setStatus(String orderId, String status) =>
      _db.collection('orders').doc(orderId).update({'status': status});

  /// Newest first. Sorted here so Firestore does not need an extra index.
  Stream<List<ShopOrder>> _orders(Query<Map<String, dynamic>> query) =>
      query.snapshots().map(
        (s) => [for (final d in s.docs) ShopOrder.fromMap(d.id, d.data())]
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      );
}

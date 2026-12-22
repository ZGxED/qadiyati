import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/cart_line.dart';
import '../models/product.dart';
import '../models/shop_order.dart';
import '../services/shop_service.dart';

/// Everything that belongs to the logged-in user: favorites, cart and orders.
class ShopProvider extends ChangeNotifier {
  final service = ShopService();
  final List<StreamSubscription> _subs = [];
  String? _uid;

  Set<String> favorites = {};
  Map<String, int> cart = {}; // product id -> quantity
  List<ShopOrder> orders = [];

  /// Called when the user logs in or out.
  void setUser(String? uid) {
    if (uid == _uid) return;
    _uid = uid;
    _stop();
    favorites = {};
    cart = {};
    orders = [];
    if (uid == null) return;

    _subs.add(
      service.favorites(uid).listen((data) {
        favorites = data;
        notifyListeners();
      }, onError: _onError),
    );
    _subs.add(
      service.cart(uid).listen((data) {
        cart = data;
        notifyListeners();
      }, onError: _onError),
    );
    _subs.add(
      service.myOrders(uid).listen((data) {
        orders = data;
        notifyListeners();
      }, onError: _onError),
    );
  }

  Future<void> toggleFavorite(String productId) =>
      favorites.contains(productId)
      ? service.removeFavorite(_uid!, productId)
      : service.addFavorite(_uid!, productId);

  Future<void> addToCart(String productId) =>
      setQuantity(productId, (cart[productId] ?? 0) + 1);

  /// A quantity of 0 removes the product.
  Future<void> setQuantity(String productId, int quantity) =>
      service.setQuantity(_uid!, productId, quantity);

  /// Matches the saved cart with the current products and prices.
  List<CartLine> cartLines(List<Product> products) => [
    for (final product in products)
      if (cart[product.id] case final quantity?) CartLine(product, quantity),
  ];

  Future<void> placeOrder({
    required String customerName,
    required List<CartLine> lines,
    required String address,
    required String phone,
  }) => service.placeOrder(
    uid: _uid!,
    customerName: customerName,
    lines: lines,
    address: address,
    phone: phone,
  );

  double get totalDonated =>
      orders.fold(0, (sum, order) => sum + order.donation);

  Set<String> get stamps => passportCities(orders);

  void _onError(Object error) => debugPrint('Shop error: $error');

  void _stop() {
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }
}

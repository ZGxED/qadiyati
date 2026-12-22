import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/product_service.dart';

/// Holds the products and categories, updated live from Firestore.
class ProductProvider extends ChangeNotifier {
  final service = ProductService();
  final List<StreamSubscription> _subs = [];
  String? _uid;

  bool loading = true;
  bool failed = false;
  List<Product> products = [];
  List<String> categories = [];

  /// Called when the user logs in or out.
  void setUser(String? uid) {
    if (uid == _uid) return;
    _uid = uid;
    _stop();
    loading = true;
    failed = false;
    products = [];
    categories = [];
    if (uid == null) return;

    _subs.add(
      service.products().listen((list) {
        products = list;
        loading = false;
        notifyListeners();
      }, onError: _onError),
    );
    _subs.add(
      service.categories().listen((list) {
        categories = list;
        notifyListeners();
      }, onError: _onError),
    );
  }

  Product? byId(String id) => products.where((p) => p.id == id).firstOrNull;

  void _onError(Object error) {
    debugPrint('Products error: $error');
    failed = true;
    loading = false;
    notifyListeners();
  }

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

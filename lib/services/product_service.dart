import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product.dart';

class ProductService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Product>> products() => _db
      .collection('products')
      .snapshots()
      .map((s) => [for (final d in s.docs) Product.fromMap(d.id, d.data())]);

  Stream<List<String>> categories() => _db
      .collection('categories')
      .orderBy('order')
      .snapshots()
      .map((s) => [for (final d in s.docs) d.data()['name'] as String]);

  // Admin only (enforced by firestore.rules).

  String newId() => _db.collection('products').doc().id;

  Future<void> save(Product product) =>
      _db.collection('products').doc(product.id).set(product.toMap());

  Future<void> delete(String id) => _db.collection('products').doc(id).delete();

  /// Fills an empty shop with sample data. Running it again resets the samples.
  Future<void> addSamples(List<String> categories, List<Product> products) {
    final batch = _db.batch();
    for (final (i, name) in categories.indexed) {
      batch.set(_db.collection('categories').doc(name), {
        'name': name,
        'order': i,
      });
    }
    for (final product in products) {
      batch.set(_db.collection('products').doc(product.id), product.toMap());
    }
    return batch.commit();
  }
}

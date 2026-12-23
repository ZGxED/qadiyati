import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/contact_message.dart';

/// Messages from customers to the Qadiyati team.
class ContactService {
  final _messages = FirebaseFirestore.instance.collection('messages');

  Future<void> send({
    required String uid,
    required String name,
    required String email,
    required String text,
  }) => _messages.add({
    'userId': uid,
    'name': name,
    'email': email,
    'text': text,
    'createdAt': FieldValue.serverTimestamp(),
  });

  /// Newest first. Admin only (enforced by firestore.rules).
  Stream<List<ContactMessage>> all() => _messages
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => [for (final d in s.docs) ContactMessage.fromMap(d.data())]);
}

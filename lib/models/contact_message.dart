import 'package:cloud_firestore/cloud_firestore.dart';

/// A message sent from the Contact us page.
class ContactMessage {
  final String name;
  final String email;
  final String text;
  final DateTime createdAt;

  const ContactMessage({
    required this.name,
    required this.email,
    required this.text,
    required this.createdAt,
  });

  factory ContactMessage.fromMap(Map<String, dynamic> data) => ContactMessage(
    name: data['name'] ?? '',
    email: data['email'] ?? '',
    text: data['text'] ?? '',
    // Empty for a moment while the server fills in the real time.
    createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
  );
}

class AppUser {
  final String name;
  final String email;
  final String role;

  const AppUser({required this.name, required this.email, required this.role});

  bool get isAdmin => role == 'admin';

  factory AppUser.fromMap(Map<String, dynamic> data) => AppUser(
    name: data['name'] ?? '',
    email: data['email'] ?? '',
    role: data['role'] ?? 'customer',
  );
}

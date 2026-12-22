/// Part of every order that goes to families in Gaza (simulated).
const donationRate = 0.70;

/// Rounded to two decimals, because 350 * 0.70 is 244.99999999999997 in code.
double donationFor(double total) =>
    (total * donationRate * 100).round() / 100;

/// 250 -> "250 EGP", 99.5 -> "99.50 EGP"
String money(double amount) {
  final isWhole = amount == amount.roundToDouble();
  return '${amount.toStringAsFixed(isWhole ? 0 : 2)} EGP';
}

// Form validators: return an error message, or null when the value is valid.

String? validateRequired(String? value) =>
    (value ?? '').trim().isEmpty ? 'This field is required' : null;

String? validateEmail(String? value) {
  final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  return valid.hasMatch((value ?? '').trim()) ? null : 'Enter a valid email';
}

String? validatePassword(String? value) =>
    (value ?? '').length < 6 ? 'Use at least 6 characters' : null;

String? validatePhone(String? value) {
  final valid = RegExp(r'^\+?[0-9]{8,15}$');
  return valid.hasMatch((value ?? '').trim())
      ? null
      : 'Enter a valid phone number';
}

String? validatePrice(String? value) {
  final price = double.tryParse((value ?? '').trim());
  return price == null || !price.isFinite || price <= 0
      ? 'Enter a price above 0'
      : null;
}

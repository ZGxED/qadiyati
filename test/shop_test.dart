import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qadiyati/helpers.dart';
import 'package:qadiyati/models/cart_line.dart';
import 'package:qadiyati/models/product.dart';
import 'package:qadiyati/models/shop_order.dart';
import 'package:qadiyati/sample_data.dart';
import 'package:qadiyati/screens/thank_you_screen.dart';
import 'package:qadiyati/theme.dart';

void main() {
  test('validators accept good input and reject bad input', () {
    expect(validateEmail('user@example.com'), isNull);
    expect(validateEmail('user@'), isNotNull);
    expect(validatePassword('123456'), isNull);
    expect(validatePassword('12345'), isNotNull);
    expect(validatePhone('01012345678'), isNull);
    expect(validatePhone('abc'), isNotNull);
    expect(validatePrice('0'), isNotNull);
    expect(validatePrice('Infinity'), isNotNull);
    expect(validateRequired('   '), isNotNull);
  });

  test('search, category, city and sort work together', () {
    expect(filterProducts(sampleProducts, search: 'KEFF').length, 2);
    expect(filterProducts(sampleProducts, category: 'Bags').length, 2);
    final result = filterProducts(
      sampleProducts,
      city: 'Khan Younis',
      sort: ProductSort.priceLow,
    );
    expect(result.map((p) => p.id), ['tatreez-tote', 'tatreez-hoodie']);
  });

  test('cart total and 70% donation', () {
    final lines = [
      CartLine(sampleProducts[0], 2), // 2 x 350
      CartLine(sampleProducts[2], 1), // 300
    ];
    expect(cartTotal(lines), 1000);
    expect(donationFor(1000), 700);
    expect(money(donationFor(350)), '245 EGP');
    expect(money(1000), '1000 EGP');
    expect(money(99.5), '99.50 EGP');
  });

  test('passport counts each city once', () {
    ShopOrder order(String city) => ShopOrder.fromMap('1', {
      'items': [
        {'name': 'x', 'price': 1, 'quantity': 1, 'city': city},
      ],
    });
    expect(passportCities([order('Rafah'), order('Rafah'), order('Jabalia')]), {
      'Rafah',
      'Jabalia',
    });
  });

  test('sample products are complete', () {
    expect(sampleProducts.map((p) => p.id).toSet().length, sampleProducts.length);
    expect(sampleProducts.map((p) => p.city).toSet(), gazaCities.toSet());
    for (final product in sampleProducts) {
      expect(sampleCategories, contains(product.category));
      expect(File(product.image).existsSync(), isTrue, reason: product.image);
    }
  });

  testWidgets('thank-you card shows the donation and says it is simulated', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: const ThankYouScreen(
          name: 'Test',
          donation: 700,
          cities: {'Rafah'},
        ),
      ),
    );
    expect(find.text('700 EGP'), findsOneWidget);
    expect(find.textContaining('simulated'), findsOneWidget);
  });
}

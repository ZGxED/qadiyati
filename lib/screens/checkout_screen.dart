import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../models/cart_line.dart';
import '../providers/product_provider.dart';
import '../providers/shop_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/common.dart';
import 'cart_screen.dart';
import 'thank_you_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _form = GlobalKey<FormState>();
  final _address = TextEditingController();
  final _phone = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _address.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _placeOrder(List<CartLine> lines) async {
    if (lines.isEmpty || !_form.currentState!.validate()) return;
    setState(() => _loading = true);
    final name = context.read<UserProvider>().profile?.name ?? '';
    try {
      await context.read<ShopProvider>().placeOrder(
        customerName: name,
        lines: lines,
        address: _address.text.trim(),
        phone: _phone.text.trim(),
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ThankYouScreen(
            name: name,
            donation: donationFor(cartTotal(lines)),
            cities: {for (final line in lines) line.product.city},
          ),
        ),
      );
    } catch (error) {
      debugPrint('Order error: $error');
      if (!mounted) return;
      setState(() => _loading = false);
      showMessage(context, 'Could not place the order. Try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;
    final lines = context.watch<ShopProvider>().cartLines(products);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SafeArea(
        child: Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _address,
                decoration: const InputDecoration(
                  labelText: 'Delivery address',
                ),
                maxLines: 2,
                validator: validateRequired,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
                keyboardType: TextInputType.phone,
                validator: validatePhone,
              ),
              const SizedBox(height: 16),
              const Text('Payment: cash on delivery'),
              const Divider(height: 32),
              for (final line in lines)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('${line.quantity} x ${line.product.name}'),
                      ),
                      Text(money(line.total)),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              TotalRows(total: cartTotal(lines)),
              const SizedBox(height: 20),
              LoadingButton(
                text: 'Place order',
                loading: _loading,
                onPressed: () => _placeOrder(lines),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

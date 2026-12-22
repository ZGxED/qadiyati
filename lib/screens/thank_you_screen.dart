import 'package:flutter/material.dart';

import '../helpers.dart';
import '../theme.dart';

/// The card shown after an order, with the amount given to families.
class ThankYouScreen extends StatelessWidget {
  final String name;
  final double donation;
  final Set<String> cities;

  const ThankYouScreen({
    super.key,
    required this.name,
    required this.donation,
    required this.cities,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: olive, width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.volunteer_activism,
                          size: 64,
                          color: palestinianRed,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          name.isEmpty ? 'Thank you' : 'Thank you, $name',
                          textAlign: TextAlign.center,
                          style: text.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          money(donation),
                          style: text.displaySmall?.copyWith(
                            color: olive,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'of your order goes to helping families in Gaza '
                          'after the war.',
                          textAlign: TextAlign.center,
                        ),
                        const Divider(height: 36),
                        Text(
                          'Passport stamps: ${cities.join(', ')}',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'University project: this donation is simulated and '
                          'no money was collected.',
                          textAlign: TextAlign.center,
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

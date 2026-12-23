import 'package:flutter/material.dart';

import '../theme.dart';

/// The loading screen: a drawing of Palestine that fades and grows into view.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOut,
          builder: (_, value, child) => Opacity(
            opacity: value,
            child: Transform.scale(scale: 0.9 + 0.1 * value, child: child),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(
                    'assets/images/palestine.png',
                    semanticLabel: 'Map of Palestine with olive branches',
                  ),
                ),
                Text(
                  'Qadiyati',
                  style: text.displaySmall?.copyWith(
                    color: olive,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text('Every order supports families in Gaza'),
                const SizedBox(height: 20),
                const SizedBox(
                  width: 140,
                  child: LinearProgressIndicator(color: palestinianRed),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

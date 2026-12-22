import 'package:flutter/material.dart';

import '../theme.dart';

void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 2)),
    );
}

/// Runs a save action and shows a message if it fails.
Future<void> trySave(BuildContext context, Future<void> Function() save) async {
  try {
    await save();
  } catch (error) {
    debugPrint('Save failed: $error');
    if (context.mounted) showMessage(context, 'Could not save. Try again.');
  }
}

/// Icon and text for empty lists and errors.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String text;

  const EmptyState({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: olive),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

/// Shows an image from the app's assets or from the internet.
class ProductImage extends StatelessWidget {
  final String image;

  const ProductImage(this.image, {super.key});

  @override
  Widget build(BuildContext context) {
    Widget onError(BuildContext context, Object error, StackTrace? stack) =>
        const Center(child: Icon(Icons.image_outlined, size: 40, color: olive));

    return image.startsWith('http')
        ? Image.network(image, fit: BoxFit.cover, errorBuilder: onError)
        : Image.asset(image, fit: BoxFit.cover, errorBuilder: onError);
  }
}

/// A filled button that shows a spinner and cannot be pressed twice.
class LoadingButton extends StatelessWidget {
  final String text;
  final bool loading;
  final VoidCallback onPressed;

  const LoadingButton({
    super.key,
    required this.text,
    required this.loading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: loading ? null : onPressed,
      child: loading
          ? const SizedBox.square(
              dimension: 22,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text),
    );
  }
}

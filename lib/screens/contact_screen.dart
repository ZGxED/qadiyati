import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../helpers.dart';
import '../providers/user_provider.dart';
import '../services/contact_service.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Sends a message to the team. Admins read it in the Admin page.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _form = GlobalKey<FormState>();
  final _message = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    final user = context.read<UserProvider>();
    setState(() => _loading = true);
    try {
      await ContactService().send(
        uid: user.uid!,
        name: user.profile?.name ?? '',
        email: user.profile?.email ?? '',
        text: _message.text.trim(),
      );
      if (!mounted) return;
      _form.currentState!.reset();
      _message.clear();
      showMessage(context, 'Message sent. Thank you!');
    } catch (error) {
      debugPrint('Contact error: $error');
      if (mounted) showMessage(context, 'Could not send. Try again.');
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final email = context.watch<UserProvider>().profile?.email ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Contact us')),
      body: SafeArea(
        child: Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Icon(Icons.forum_outlined, size: 56, color: olive),
              const SizedBox(height: 12),
              Text(
                'A question about an order, a product or our cause? '
                'Write to the Qadiyati team. Your message is sent with your '
                'account email: $email',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _message,
                decoration: const InputDecoration(
                  labelText: 'Your message',
                  alignLabelWithHint: true,
                ),
                minLines: 5,
                maxLines: 8,
                maxLength: 1000,
                validator: validateRequired,
              ),
              const SizedBox(height: 12),
              LoadingButton(
                text: 'Send message',
                loading: _loading,
                onPressed: _send,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

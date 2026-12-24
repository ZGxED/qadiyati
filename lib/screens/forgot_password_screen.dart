import 'package:flutter/material.dart';

import '../helpers.dart';
import '../services/auth_service.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Asks for an email. Firebase then sends a link to choose a new password.
class ForgotPasswordScreen extends StatefulWidget {
  /// The email already typed on the login screen, if any.
  final String email;
  final Future<void> Function(String email) sendLink;

  const ForgotPasswordScreen({
    super.key,
    this.email = '',
    required this.sendLink,
  });

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _form = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.email);
  bool _loading = false;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await widget.sendLink(_email.text.trim());
      _sent = true;
    } catch (error) {
      debugPrint('Reset error: $error');
      if (mounted) showMessage(context, authErrorMessage(error));
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot password')),
      body: _sent
          // Says "if", so nobody can use this page to find out who has an account.
          ? const EmptyState(
              icon: Icons.mark_email_read_outlined,
              text:
                  'If this email has an account, we sent it a link to choose a '
                  'new password. Check your spam folder too, then come back '
                  'and log in.',
            )
          : SafeArea(
              child: Form(
                key: _form,
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    const Icon(Icons.lock_reset, size: 56, color: olive),
                    const SizedBox(height: 12),
                    const Text(
                      'Enter your account email and we will send you a link to '
                      'choose a new password.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _email,
                      decoration: const InputDecoration(labelText: 'Email'),
                      keyboardType: TextInputType.emailAddress,
                      validator: validateEmail,
                    ),
                    const SizedBox(height: 20),
                    LoadingButton(
                      text: 'Send link',
                      loading: _loading,
                      onPressed: _send,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'There is no username: you log in with your email. Not '
                      'sure which one you used? Try each of your emails. Only '
                      'the one with an account gets a link.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

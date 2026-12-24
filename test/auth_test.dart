import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qadiyati/screens/forgot_password_screen.dart';
import 'package:qadiyati/screens/login_screen.dart';
import 'package:qadiyati/services/auth_service.dart';

void main() {
  test('login errors never say if the email or the password was wrong', () {
    final messages = {
      for (final code in [
        'invalid-credential',
        'user-not-found',
        'wrong-password',
      ])
        authErrorMessage(FirebaseAuthException(code: code)),
    };
    expect(messages, {'Wrong email or password.'});
  });

  test('signing up with a used email explains the problem', () {
    expect(
      authErrorMessage(FirebaseAuthException(code: 'email-already-in-use')),
      'This email already has an account.',
    );
  });

  testWidgets('the eye button shows and hides the password', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    bool hidden() =>
        tester.widget<EditableText>(find.byType(EditableText).last).obscureText;

    expect(hidden(), isTrue);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(hidden(), isFalse);
    await tester.tap(find.byTooltip('Hide password'));
    await tester.pump();
    expect(hidden(), isTrue);
  });

  testWidgets('forgot password checks the email, then sends the link', (
    tester,
  ) async {
    final sentTo = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: ForgotPasswordScreen(
          email: 'wrong',
          sendLink: (email) async => sentTo.add(email),
        ),
      ),
    );

    await tester.tap(find.text('Send link'));
    await tester.pump();
    expect(find.text('Enter a valid email'), findsOneWidget);
    expect(sentTo, isEmpty);

    await tester.enterText(find.byType(TextFormField), ' user@example.com ');
    await tester.tap(find.text('Send link'));
    await tester.pumpAndSettle();
    expect(sentTo, ['user@example.com']);
    expect(find.textContaining('If this email has an account'), findsOneWidget);
  });

  testWidgets('forgot password shows an error when there is no internet', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ForgotPasswordScreen(
          email: 'user@example.com',
          sendLink: (_) async =>
              throw FirebaseAuthException(code: 'network-request-failed'),
        ),
      ),
    );
    await tester.tap(find.text('Send link'));
    await tester.pump();
    expect(find.text('Check your internet connection.'), findsOneWidget);
    expect(find.textContaining('If this email'), findsNothing);
  });
}

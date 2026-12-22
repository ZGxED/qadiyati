import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/product_provider.dart';
import 'providers/shop_provider.dart';
import 'providers/user_provider.dart';
import 'screens/login_screen.dart';
import 'screens/main_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const QadiyatiApp());
}

class QadiyatiApp extends StatelessWidget {
  const QadiyatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        // These two reload their data whenever the logged-in user changes.
        ChangeNotifierProxyProvider<UserProvider, ProductProvider>(
          lazy: false,
          create: (_) => ProductProvider(),
          update: (_, user, products) => products!..setUser(user.uid),
        ),
        ChangeNotifierProxyProvider<UserProvider, ShopProvider>(
          lazy: false,
          create: (_) => ShopProvider(),
          update: (_, user, shop) => shop!..setUser(user.uid),
        ),
      ],
      child: MaterialApp(
        title: 'Qadiyati',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const StartScreen(),
      ),
    );
  }
}

/// Shows the shop when logged in, otherwise the login screen.
class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    if (user.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return user.uid == null ? const LoginScreen() : const MainScreen();
  }
}

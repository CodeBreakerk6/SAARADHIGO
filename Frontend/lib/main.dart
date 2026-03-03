import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'services/api_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final token = await ApiService.getToken();
  final bool isLoggedIn = token != null && token.isNotEmpty;

  runApp(DriverApp(isLoggedIn: isLoggedIn));
}

class DriverApp extends StatelessWidget {
  final bool isLoggedIn;

  const DriverApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Driver App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      // 👇 If token exists, go directly to HomeScreen
      home: isLoggedIn ? const HomeScreen() : const LoginScreen(),

      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
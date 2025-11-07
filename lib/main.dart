import 'package:flutter/material.dart';
import 'themes/app_theme.dart';
import 'pages/login_page.dart';
import 'pages/feed_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void _handleLogin(BuildContext context, String username, String password) {
    // Hardcoded credentials
    if (username == 'admin' && password == 'password') {
      Navigator.of(context).pushReplacementNamed('/feed');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid credentials')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Feed App',
      theme: AppTheme.themeData,
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(onLogin: (username, password) => _handleLogin(context, username, password)),
        '/feed': (context) => FeedPage(),
      },
    );
  }
}
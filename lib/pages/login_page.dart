import 'package:flutter/material.dart';
import '../organisms/login_screen.dart';

class LoginPage extends StatelessWidget {
  final Function(String username, String password) onLogin;

  const LoginPage({Key? key, required this.onLogin}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: LoginScreen(onLogin: onLogin),
        ),
      ),
    );
  }
}
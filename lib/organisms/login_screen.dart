import 'package:flutter/material.dart';
import '../molecules/login_form.dart';

class LoginScreen extends StatelessWidget {
  final Function(String username, String password) onLogin;

  const LoginScreen({Key? key, required this.onLogin}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Welcome',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          SizedBox(height: 32),
          LoginForm(onLogin: onLogin),
        ],
      ),
    );
  }
}
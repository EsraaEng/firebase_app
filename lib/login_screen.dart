import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(controller: _email, decoration: const InputDecoration(hintText: "Email")),
          TextField(controller: _password, decoration: const InputDecoration(hintText: "Password"), obscureText: true),
          ElevatedButton(
            onPressed: () => _auth.signIn(_email.text, _password.text),
            child: const Text("Login"),
          ),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen())),
            child: const Text("Don't have an account? Sign Up"),
          ),
        ],
      ),
    );
  }
}
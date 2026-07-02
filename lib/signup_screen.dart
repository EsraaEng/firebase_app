import 'package:flutter/material.dart';
import 'auth_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Column(
        children: [
          TextField(controller: _email, decoration: const InputDecoration(hintText: "Email")),
          TextField(controller: _password, decoration: const InputDecoration(hintText: "Password")),
          ElevatedButton(
            onPressed: () async {
              await _auth.signUp(_email.text, _password.text);
              Navigator.pop(context);
            },
            child: const Text("Register"),
          ),
        ],
      ),
    );
  }
}
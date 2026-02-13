import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Screen'),
      ),
      body:  Center(
        child: IconButton.filled(onPressed: (){

        // 0Auth with google sign in flow.
        // Fetch the token and store it securely.

        }, icon: Icon(Icons.login_outlined),)
      ),
    );
  }
}
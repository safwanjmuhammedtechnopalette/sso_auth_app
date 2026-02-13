import 'package:flutter/material.dart';
import 'package:sso_auth_app/src/screens/home_screen.dart';
import 'package:sso_auth_app/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SSO - Auth App',
      theme: AppTheme.lightTheme,
      home: HomeScreen(),
    );
  }
}

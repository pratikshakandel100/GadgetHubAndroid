import 'package:flutter/material.dart';
import 'package:gadget_hub/feature/auth/presentation/register/register_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: RegisterScreen());
  }
}

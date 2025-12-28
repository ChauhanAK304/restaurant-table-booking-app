import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'auth/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyTableApp());
}

class MyTableApp extends StatelessWidget {
  const MyTableApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Table',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const LoginScreen(),
    );
  }
}

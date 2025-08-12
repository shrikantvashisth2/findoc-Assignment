import 'package:findoc_assignment/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'image_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/home': (context) => const ImageListScreen(),
      },
    );
  }
}

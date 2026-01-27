import 'package:flutter/material.dart';
import '../screen/intro_screen.dart';
import '../screen/home_screen.dart';
import '../screen/list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LazyColumn Demo',
      initialRoute: '/',
      routes: {
        '/': (context) => const IntroScreen(),
        '/home': (context) => const HomeScreen(),
        '/list': (context) => const ListScreen(),
      },
    );
  }
}

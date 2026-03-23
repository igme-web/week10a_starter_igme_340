import 'package:flutter/material.dart';
import 'game.dart';
import 'active.dart';
import 'available.dart';
import 'details.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context)=>MainPage(),
        '/active': (context)=>ActiveAbilitiesPage(),
        '/available': (context)=>AvailableAbilitiesPage(),
        '/details': (context)=>DetailsPage()
      },
    );
  }
}

import "package:flutter/material.dart";
import './screen/home_screen.dart';
import './screen/bmi_result_screen.dart';
import './screen/widgets_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      routes: {
        '/home': (context) => HomeScreen(),
        '/bmi-result': (context) => BmiResultScreen(),
        '/widgets': (context) => WidgetsScreen(),
      },
    );
  }
}

import 'package:first_app/splash_screen.dart';
import 'package:first_app/weather%20screen.dart';
import 'package:flutter/material.dart';

import 'count.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: WeatherScreen(),
    );
  }
}
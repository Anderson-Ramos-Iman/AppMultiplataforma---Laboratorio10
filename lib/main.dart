import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const NetStreamApp());
}

// Widget raiz de la aplicacion educativa de streaming.
class NetStreamApp extends StatelessWidget {
  const NetStreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NetStream Peru',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080808),
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE50914),
          brightness: Brightness.dark,
        ),
        fontFamily: 'Lato',
      ),
      home: const HomeScreen(),
    );
  }
}

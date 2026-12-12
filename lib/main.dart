import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'splash_screen.dart';

void main() {
  runApp(const RuschaApp());
}

class RuschaApp extends StatelessWidget {
  const RuschaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rus tili 2 oyda',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kBlue),
        scaffoldBackgroundColor: kBg,
      ),
      home: const SplashScreen(),
    );
  }
}

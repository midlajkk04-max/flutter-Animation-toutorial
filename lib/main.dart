import 'package:animation_project/screens/Home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AnimationLabApp());
}

class AnimationLabApp extends StatelessWidget {
  const AnimationLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animation Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xfff7f4ff),
      ),
      home: HomeScreen(),
    );
  }
}
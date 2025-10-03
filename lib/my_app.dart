import 'package:flutter/material.dart';
import 'package:jokesapp/design/theme.dart';
import 'package:jokesapp/joke_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jokes',
      theme: themeApp,
      home: const JokeScreen(),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:roll_dice_game/home.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Roll-Dice-Game',
      theme: ThemeData(primaryColor: Colors.deepPurple),
      home: HomePage(),
    );
  }
}

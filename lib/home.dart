import 'dart:math';
import 'package:flutter/material.dart';

final randomNumber = Random();

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var currentDiceRoll = 6;

  void rollDice() {
    setState(() {
      currentDiceRoll = randomNumber.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('images/dice-$currentDiceRoll.png', width: 100),
            SizedBox(height: 20.5),
            TextButton(
              onPressed: rollDice,
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              child: Text('Roll-Dice', style: TextStyle(fontSize: 18.5)),
            ),
          ],
        ),
      ),
    );
  }
}

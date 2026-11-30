import 'package:flutter/material.dart';
import 'package:quiz_app2/questions_screen.dart';
import 'package:quiz_app2/start_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  Widget? activeScreen; // ? = can start as null

  @override
  void initState() {
    // Set the first screen here, because switchScreen doesn't exist yet
    // when the variables at the top are created
    activeScreen = StartScreen(switchScreen);
    super.initState();
  }

  void switchScreen() {
    setState(() {
      activeScreen = const QuestionsScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    return activeScreen!;
  }
}
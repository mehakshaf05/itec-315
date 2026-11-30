import 'package:flutter/material.dart';
import 'package:quiz_app2/answer_button.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // take all available width
      child: Container(
        margin: const EdgeInsets.all(40), // space from screen edges
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // center vertically
          crossAxisAlignment: CrossAxisAlignment.stretch, // buttons full width
          children: [
            const Text(
              'The question...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            AnswerButton(answerText: 'Answer 1', onTap: () {}),
            AnswerButton(answerText: 'Answer 2', onTap: () {}),
            AnswerButton(answerText: 'Answer 3', onTap: () {}),
            AnswerButton(answerText: 'Answer 4', onTap: () {}),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.listset, {super.key});
  final void Function() listset;
  @override
  Widget build(context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, 
      children: [
        Image.asset('assets/images/quiz-logo.png'),
        const SizedBox(height: 30,),
        const Text('Learn flutter on the fun way!',
            style: TextStyle(fontSize: 22, color: Colors.white)),
        const SizedBox(
          height: 20,
        ),
        OutlinedButton.icon(
            onPressed: listset,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.arrow_right_alt),
            label: const Text('Start Quiz'),
          )
      ]),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_application_2/answer_button.dart';
import 'package:flutter_application_2/data/questions.dart';


class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({
    super.key,
    required this.onSelectAnswer,
  });

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    // currentQuestionIndex = currentQuestionIndex + 1;
    // currentQuestionIndex += 1;
    setState(() {
      currentQuestionIndex++; // increments the value by 1
    });
  }
  @override
  Widget build(context) {
    final currentQuesstion = questions[currentQuestionIndex];  
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          
          children: [
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 25.0),
               child: Text(
                currentQuesstion.text,
                style:const  TextStyle(fontSize: 20,
                color: Color.fromARGB(255, 255, 255, 255),
                fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center),
                
             ),
            
            const SizedBox(
              height: 20,
            ),
            ...currentQuesstion.getShuffledAnswers().map((answer) {
              return AnswerButton(answerText: answer, ontap:() {
                answerQuestion(answer);
              }
            );
           }
            )
          ],
        ),
      ),
    );
  }
}

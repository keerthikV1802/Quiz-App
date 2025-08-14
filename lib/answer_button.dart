import 'package:flutter/material.dart'; 

class AnswerButton extends StatelessWidget  {
  const AnswerButton({super.key,required this.answerText,required this.ontap});
  final String answerText;
  final void Function() ontap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: ontap,
     style: ElevatedButton.styleFrom(foregroundColor:Colors.black,padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 40)),
     child: Text(answerText,textAlign: TextAlign.center,),
     );
  }
}
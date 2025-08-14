import 'package:flutter/material.dart';

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map(
            (data) {
              return Row(
                children: [
                  
                  
                  Expanded(
                    child: Column(
                    
                      children: [
                        Text(data['question'] as String,
                        style: const TextStyle(color:  Color.fromARGB(255, 254, 254, 254),
                        fontWeight: FontWeight.bold
                        )),
                        const SizedBox(
                          height: 10,
                        ),
                        
                        
  
                        Text(data['user_answer'] as String,
                        style: const TextStyle(color: Color.fromARGB(255, 202, 171, 252),
                        fontWeight: FontWeight.bold
                        ),
                        
                        ),
                        Text(data['correct_answer'] as String, 
                        style: const TextStyle(color: Color.fromARGB(255, 181, 254, 246)
                        ,fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
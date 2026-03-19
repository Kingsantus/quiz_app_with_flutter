import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz/question_identifier.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem({super.key, required this.itemData});

  final Map<String, Object> itemData;

  @override
  Widget build(BuildContext context) {
    final isCorrecttAnswer = itemData['user_answer'] == itemData['correct_answer'];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuestionIdentifier(
          isCorrectAnswer: isCorrecttAnswer,
          questionIndex: itemData['question_index'] as int,
        ),
        SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(itemData['question'] as String, style: GoogleFonts.poppins(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),),
              SizedBox(height: 5),
              Text(itemData['user_answer'] as String, style: TextStyle(color: Color.fromRGBO(255, 202, 171, 252)),),
              Text(itemData['correct_answer'] as String, style: TextStyle(color: Color.fromRGBO(255, 181, 254, 246)),),
            ],
          ),
        ),
      ],
    );
  }
}
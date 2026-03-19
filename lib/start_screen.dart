import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});


  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Center(child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
      Image.asset("assets/images/quiz-logo.png", width: 300, color: Color.fromRGBO(193, 190, 190, 1),),
      SizedBox(height: 80,),
      Text("Learn Flutter the fun way!", style: GoogleFonts.lato(fontSize: 24, color: const Color.fromARGB(255, 110, 79, 234))),
      SizedBox(height: 30,),
      OutlinedButton.icon(
        onPressed: startQuiz,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color.fromARGB(255, 140, 89, 242),
          side: BorderSide(color: Colors.white),
          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        ),
        icon: const Icon(Icons.arrow_right_alt),
        label: const Text('Start Quiz'))
      ],
      
    ));
  }
}

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
class StartScreen extends StatelessWidget {
  const StartScreen( this.startQuiz,{super.key});
  final void Function() startQuiz;
  @override
  Widget build(context) {
    return  Center(
      child:Column(
        mainAxisSize: MainAxisSize.min,
       children:[
        Image.asset('assets/images/quiz-logo.png',
        width : 300,
        color:const Color.fromARGB(54, 252, 242, 242),
        ),
       const  SizedBox(height: 20),
         Text(
          'Learn flutter the fun way!',
          style:GoogleFonts.lato(
        color : const Color.fromARGB(255, 238, 195, 195),
        fontSize:24,
        ), 
        ),
        const SizedBox(height:30),
        OutlinedButton.icon(
        onPressed:startQuiz,
        style : OutlinedButton.styleFrom(
          foregroundColor :Colors.white,
        ),
        icon:const Icon(Icons.arrow_right_alt),
         label: const Text('Start Quiz'),
         )
       ],
      ),
    );
  }
}

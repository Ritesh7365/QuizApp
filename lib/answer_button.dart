import 'package:flutter/material.dart';
class AnswerButton extends StatelessWidget {
  //Bcoz of required the  arguments will behave as a positional arguments.....
   
  const  AnswerButton({super.key,
  required this.answerText,
   required this.onTap,
   });
  final String answerText;
  final void Function()onTap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding :const EdgeInsets.symmetric(
          vertical:10,
          horizontal:40,
        ),
        backgroundColor: const Color.fromARGB(255, 2, 28, 50),
        foregroundColor: Colors.white,
        shape:RoundedRectangleBorder(
          borderRadius:BorderRadius.circular(40),
        ), 
      ),
      child: Text(answerText,textAlign: TextAlign.center,),
    );
  }
}

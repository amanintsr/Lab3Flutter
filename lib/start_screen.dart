import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget{
  StartScreen (this.startQuiz,{super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/quiz-logo.png', 
                  width : 300,
                ),
                const SizedBox(height: 50),
                
                //quiz title
                const Text(
                  "Flutter Quiz App", 
                  style:TextStyle(color: Colors.white, fontSize: 24) ,
                ),
                const SizedBox(height: 20),

                //button to start quiz
                OutlinedButton.icon(
                  onPressed: (){
                    startQuiz();
                  }, 
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side:const BorderSide(width: 2, color: Colors.white),
                  ),
                label: const Text("Start Quiz"),
                icon : const Icon(Icons.arrow_right_alt),
                iconAlignment: IconAlignment.end,
                ),
              ],
            ),
          );
  }
}
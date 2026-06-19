import 'package:flutter/material.dart';

class QuizResults extends StatefulWidget {
  const QuizResults({super.key});

  @override
  State<QuizResults> createState() => _QuizResultsState();
}

class _QuizResultsState extends State<QuizResults> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: .symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              SizedBox(height: 170),
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/icon.png'),
              ),
              SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  text: 'Quiz ',
                  style: TextStyle(
                    color: Color(0xFFEE7B59),
                    fontSize: 33,
                    fontWeight: .w700,
                  ),
                  children: [
                    TextSpan(
                      text: 'Completed',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 33,
                        fontWeight: .w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              SizedBox(height: 350, width: 320,
                child: RichText(
                  textAlign: .center,
                  text: TextSpan(
                    text:
                        "Gear up for a quick quiz! You've got just and 30 seconds per question. Tap the info icon at the top right to check out the module each question comes from. Let's see what you've got!",
                    style: TextStyle(
                      color: Color(0xFF9A9A9A),
                      fontSize: 15,
                      fontWeight: .w500,
                    ),
                    children: [
                      TextSpan(
                        text: 'Goodluck!',
                        style: TextStyle(color: Color(0xFFEE7B59)),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20,),
              
            ],
          ),
        ),
      ),
    );
  }
}

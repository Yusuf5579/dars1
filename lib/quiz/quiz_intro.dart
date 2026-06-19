import 'package:dars1/quiz/quiz_screen.dart';
import 'package:flutter/material.dart';

class QuizIntro extends StatelessWidget {
  const QuizIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: .symmetric(vertical: 200, horizontal: 20),
            child: Center(
              child: SizedBox(
                height: 348,
                width: 320,
                child: Center(
                  child: Column(
                    spacing: 10,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: 'Ready for a',
                          style: TextStyle(fontSize: 33, fontWeight: .w600),
                          children: [
                            TextSpan(
                              text: ' Quiz?',
                              style: TextStyle(
                                color: Color(0xFFEE7B59),
                                fontSize: 33,
                                fontWeight: .w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      RichText(
                        textAlign: .center,
                        text: TextSpan(
                          text:
                              "Gear up for a quick quiz! You've got just and 30 seconds per question. Tap the info icon at the top right to check out the module each question comes from. Let's see what you've got! - ",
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
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: .only(left: 30),
        child: Container(
          height: 54,
          width: .infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
          child: FloatingActionButton(
            backgroundColor: Color(0xFFEE7B59),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QuizScreen()),
              );
            },
            child: Text(
              'Start the Quiz!',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

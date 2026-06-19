import 'dart:ui_web';

import 'package:dars1/lessons.dart/class.dart';
import 'package:dars1/models/quiz_model.dart';
import 'package:dars1/quiz/quiz_results.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  PageController controller = PageController();
  int correctAnswers = 0;
  int incorrectAnswers = 0;
  int selected = -1;
  bool checked = false;
  List<Map<String, dynamic>> details = [
    {
      'quiz': 'Which planet in our solar system is known as the Red Planet?',
      'answers': ['Venus', 'Mars', 'Jupiter', 'Saturn'],
      'correctAnswer': 1,
    },
    {
      'quiz':
          'What is the main purpose of using widgets in Flutter applications?',
      'answers': [
        'To manage databases',
        'To create user interface elements',
        'To connect to the internet',
        'To store files locally',
      ],
      'correctAnswer': 1,
    },
    {
      'quiz':
          'Which programming language is primarily used for Flutter development?',
      'answers': ['Java', 'Kotlin', 'Swift', 'Dart'],
      'correctAnswer': 3,
    },
    {
      'quiz': 'What is the largest mammal currently living on Earth today?',
      'answers': ['African Elephant', 'GIraffe', 'Blue Whale', 'Polar Bear'],
      'correctAnswer': 2,
    },
  ];

  int page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 246, 246, 246),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 246, 246, 246),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: IconButton.styleFrom(backgroundColor: Colors.white),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Container(
          height: 30,
          width: 108,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Color(0xFFEE7B59),
          ),
          alignment: .center,
          child: Text(
            '30 Seconds',
            style: TextStyle(fontSize: 12, color: Colors.white),
          ),
        ),
        centerTitle: true,
        actionsPadding: .only(right: 20),
        actions: [
          Text(
            '${page + 1}/${details.length}',
            style: TextStyle(fontSize: 12, fontWeight: .w600),
          ),
          SizedBox(width: 5),
          Container(
            height: 15,
            width: 15,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/info.png'),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    page = value;
                  });
                },
                controller: controller,
                itemCount: details.length,
                // physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final Quizs quizs = Quizs(
                    question: details[index]['quiz'],
                    answers: details[index]['answers'] ?? [],
                    correctAnswer: details[index]['correctAnswer'] ?? 0,
                  );
                  int correct = quizs.correctAnswer;
                  return Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        quizs.question,
                        style: TextStyle(fontWeight: .w900, fontSize: 16),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'The easiest one! You can solve this!',
                        style: TextStyle(
                          color: Color(0xFF9298A0),
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        height: 213,
                        width: .infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/opa.png'),
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      SizedBox(height: 20),
                      Expanded(
                        child: ListView.separated(
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 20),
                          itemCount: quizs.answers.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: checked
                                  ? null
                                  : () {
                                      setState(() {
                                        selected = index;
                                      });
                                    },
                              child: Container(
                                height: 60,
                                width: .infinity,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: selected == index
                                        ? (checked
                                              ? (index == quizs.correctAnswer
                                                    ? Colors.green
                                                    : Colors.red)
                                              : Color(0xFFEE7B59))
                                        : (checked &&
                                                  index == quizs.correctAnswer
                                              ? Colors.green
                                              : Color(0xFFEEEEEE)),
                                  ),
                                  color: selected == index
                                      ? (checked
                                            ? (index == quizs.correctAnswer
                                                  ? Color(
                                                      0xFF00D555,
                                                    ).withValues(alpha: .1)
                                                  : Color(
                                                      0xFFFF5555,
                                                    ).withValues(alpha: .1))
                                            : Colors.white)
                                      : (checked && index == quizs.correctAnswer
                                            ? Color(
                                                0xFF00D555,
                                              ).withValues(alpha: .1)
                                            : Colors.white),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: .only(left: 10),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        fillColor: .resolveWith((states) {
                                          if (!checked && selected == index) {
                                            return Color(0xFFEE7B59);
                                          }

                                          if (checked &&
                                              index == quizs.correctAnswer) {
                                            return Colors.green;
                                          }

                                          if (selected == index) {
                                            return Colors.red;
                                          }

                                          return Colors.white;
                                        }),
                                        shape: CircleBorder(),
                                        side: BorderSide(
                                          color: Color(0xFFEEEEEE),
                                        ),
                                        value: selected == index,
                                        onChanged: checked
                                            ? null
                                            : (value) {
                                                setState(() {
                                                  selected = index;
                                                });
                                              },
                                      ),
                                      Text(
                                        quizs.answers[index],
                                        style: TextStyle(
                                          color: Color(0xFF9298A0),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: .only(left: 30),
        child: Container(
          height: 54,
          width: .infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
          child: FloatingActionButton(
            backgroundColor: selected == -1
                ? Color(0xFFD0D0D0)
                : Color(0xFFEE7B59),
            onPressed: selected == -1
                ? null
                : () {
                    if (!checked) {
                      if (selected == details[selected]['correctAnswer']) {
                        correctAnswers ++;
                      } else if (selected != details[selected]['correctAnswer']) {
                        incorrectAnswers ++;
                      }
                      setState(() {
                        checked = true;
                      });
                    } else if (page == details.length - 1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QuizResults()),
                      );
                    } else {
                      selected = -1;
                      checked = false;
                      controller.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    }
                  },

            child: Text(
              checked
                  ? (page == details.length - 1
                        ? 'Complete quiz'
                        : 'Next question')
                  : 'Check',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

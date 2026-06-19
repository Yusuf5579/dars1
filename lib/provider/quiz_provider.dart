import 'package:flutter/material.dart';

class QuizProvider extends ChangeNotifier {
  List<Map<String, dynamic>> details = [
    {
      'quiz': 'Which planet in our solar system is known as the Red Planet?',
      'answers': ['Venus', 'Mars', 'Jupiter', 'Saturn'],
    },
    {
      'quiz': 'What is the main purpose of using widgets in Flutter applications?',
      'answers': ['To manage databases', 'To create user interface elements', 'To connect to the internet', 'To store files locally'],
    },
    {
      'quiz': 'Which programming language is primarily used for Flutter development?',
      'answers': ['Java', 'Kotlin', 'Swift', 'Dart'],
    },
    {
      'quiz': 'What is the largest mammal currently living on Earth today?',
      'answers': ['African Elephant', 'GIraffe', 'Blue Whale', 'Polar Bear'],
    },
  ];
}

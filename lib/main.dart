import 'package:dars1/countries/countries_screen.dart';
import 'package:dars1/http_learning/coffee_http.dart/httpAtAll.dart';
import 'package:dars1/http_learning/coffee_http.dart/http_coffee.dart';
import 'package:dars1/http_learning/coffee_http.dart/http_screen.dart';
import 'package:dars1/http_learning/http_exp.dart';
import 'package:dars1/http_learning/http_final.dart';
import 'package:dars1/http_learning/http_full.dart';
import 'package:dars1/http_learning/User/user_screen.dart';
import 'package:dars1/lessons.dart/vegBox/chesnok.dart';
import 'package:dars1/lessons.dart/countersCreen.dart';
import 'package:dars1/lessons.dart/cls.dart';
import 'package:dars1/lessons.dart/bottom.dart';
import 'package:dars1/lessons.dart/Homework3.dart';
import 'package:dars1/lessons.dart/class.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffee.dart';
import 'package:dars1/lessons.dart/coffee2.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/Intro.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffeemenu.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffeemenu2.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/delivery.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/tony.dart';
import 'package:dars1/lessons.dart/Account.dart/google.dart';
import 'package:dars1/lessons.dart/Account.dart/google2.dart';
import 'package:dars1/lessons.dart/draw.dart';
import 'package:dars1/lessons.dart/game.dart';
import 'package:dars1/lessons.dart/notes_screen.dart';
import 'package:dars1/lessons.dart/pageview.dart/vendors.dart';
import 'package:dars1/lessons.dart/pageview.dart/view1.dart';
import 'package:dars1/models/http_final_model.dart';
import 'package:dars1/lessons.dart/play_pause.dart';
import 'package:dars1/provider/counter_provider.dart';
import 'package:dars1/provider/check_provider.dart';
import 'package:dars1/provider/notes_provider.dart';
import 'package:dars1/provider/play_pause_provider.dart';
import 'package:dars1/provider/switch_provider.dart';
import 'package:dars1/lessons.dart/searchs.dart/search.dart';
import 'package:dars1/lessons.dart/searchs.dart/search2.dart';
import 'package:dars1/lessons.dart/tap.dart/page1.dart';
import 'package:dars1/lessons.dart/field.dart';
import 'package:dars1/lessons.dart/homescreen.dart';
import 'package:dars1/lessons.dart/homework.dart';
import 'package:dars1/lessons.dart/homework2.dart';
import 'package:dars1/lessons.dart/userr.dart';
import 'package:dars1/quiz/quiz_intro.dart';
import 'package:dars1/quiz/quiz_results.dart';
import 'package:dars1/quiz/quiz_screen.dart';
import 'package:dars1/repositories/http_final_repository.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => CheckProvider()),
          ChangeNotifierProvider(create: (context) => SwitchProvider()),
        ],
        child: ChangeNotifierProvider(
          create: (context) => PlayPauseProvider(),
          child: QuizResults(),
        ),
      ),
    );
  }
}

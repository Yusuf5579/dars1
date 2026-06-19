import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int counter  = 0;

  void plus() {
    if (counter ==33){
      counter =0;
    } else {
      counter ++;
    } notifyListeners();
  }
   void minus() {
    if (counter ==33){
      counter =0;
    } else {
      counter --;
    } notifyListeners();
  }
   void kill() {
    counter -= counter;
    notifyListeners();
    } 
  }

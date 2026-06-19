import 'package:flutter/material.dart';

class CheckProvider extends ChangeNotifier{
   String selectedColor = 'Blue';

  int count = 0;
  bool agree = false;
  bool agree2 = true;
  bool agree3 = true;
  double ovoz = 100;
 
  int son = 0;
  int son2 = 0;
  String? answ;
  void check1(bool value) {
   agree = value;
   notifyListeners();
  } void check2(bool value) {
   agree2 = value;
   notifyListeners();
  } void check3(bool value) {
   agree3 = value;
   notifyListeners();
  }void radio(String value) {
   answ = value;
   notifyListeners();
  }void selected(String value) {
   selectedColor = value;
   notifyListeners();
  }void sound(double value) {
   ovoz = value;
   notifyListeners();
  }void like() {
   son++;
   notifyListeners();
  }void remove() {
   son -= son;
   notifyListeners();
  }void minus() {
    if (son2>0) {
      son2 --;
    }
   notifyListeners();
  }void plus() {
   son2 ++;
   notifyListeners();
  }
}
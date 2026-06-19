import 'package:flutter/cupertino.dart';

class SwitchProvider extends ChangeNotifier {

   bool isSwitch = true;
  bool isSwitch2 = false;
  bool isSwitch3 = true;
  bool isSwitch4 = true;

  void switch1(bool value) {
   isSwitch = value;
   notifyListeners();
  }void switch2(bool value) {
   isSwitch2 = value;
   notifyListeners();
  }void switch3(bool value) {
   isSwitch3 = value;
   notifyListeners();
  }void switch4(bool value) {
   isSwitch4 = value;
   notifyListeners();
  }
}
import 'package:flutter/cupertino.dart';

class PlayPauseProvider extends ChangeNotifier {

  bool isPlaying = false;
  bool isPlaying2 = false;
  bool isPlaying3 = false;

 void play () {
    isPlaying = true;
    notifyListeners();
  } void play2 () {
    isPlaying2 = true;
    notifyListeners();
  } void play3 () {
    isPlaying3 = true;
    notifyListeners();
  }
  void pause () {
    isPlaying = false;
    notifyListeners();
  }
    void pause2 () {
    isPlaying2 = false;
    notifyListeners();
  }  void pause3 () {
    isPlaying3 = false;
    notifyListeners();
  }
}
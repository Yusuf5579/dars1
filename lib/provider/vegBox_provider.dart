import 'package:flutter/cupertino.dart';

class VegboxProvider extends ChangeNotifier {
  PageController pageController = PageController();
  int page = 0;
  List<String> images = [
    'assets/images/ovqat.png',
    'assets/images/strawberry.jpg',
    'assets/images/ramen.jpg',
  ];
   void plus (){
    pageController.nextPage(duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
    

    notifyListeners();
   } void minus (){
    pageController.previousPage(duration: Duration(milliseconds: 500), curve: Curves.easeOutQuart);
   
    notifyListeners();
   }
}

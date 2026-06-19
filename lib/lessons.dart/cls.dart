import 'package:flutter/material.dart';

class Macbook {
  String model = 'Air M3';
  Color color = Colors.black;
  double screenSize = 13.3;



  Macbook (this.color, this.model, this.screenSize);

}

void Main () {
  Macbook pc = Macbook(Colors.blue, 'Air M2', 13.3);
Macbook pc1 = Macbook(Colors.red, 'Air M3', 13.3);
print(pc.model);
print(pc1.model);

}

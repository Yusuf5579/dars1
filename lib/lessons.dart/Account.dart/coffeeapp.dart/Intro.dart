import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffeemenu.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Intro extends StatelessWidget {
  const Intro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF060807),
      body: Stack(
        children: [
          Image(image: AssetImage('assets/images/twocofe.png')),
          Align(
            alignment: .bottomCenter,
            child: Container(
              height: 378,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0),
                    Colors.black.withValues(alpha: 7.9),
                    Colors.black,
                  ],
                  begin: .topCenter,
                  end: .bottomCenter,
                ),
              ),
            ),
          ),
          Align(
            alignment: .bottomCenter,
            child: Container(
              height: 378,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0),
                    Colors.black.withValues(alpha: 7.9),
                    Colors.black,
                  ],
                  begin: .topCenter,
                  end: .bottomCenter,
                ),
              ),
            ),
          ),
          Align(
            alignment: .bottomCenter,
            child: Container(
              height: 378,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0),
                    Colors.black.withValues(alpha: 7.9),
                    Colors.black,
                  ],
                  begin: .topCenter,
                  end: .bottomCenter,
                ),
              ),
            ),
          ),
          Align(
            alignment: .bottomCenter,
            child: Container(
              height: 378,
              width: double.infinity,
              color: Color(0xFF1BAE76).withValues(alpha: 0.5),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(39),
                    child: SizedBox(
                      height: 150,
                      width: 315,
                      child: Column(
                        children: [
                          Text(
                            'Elevate your coffee experience at \nKopi Kap',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: .w600,
                              color: Colors.white,
                            ),
                            textAlign: .center,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Where coffee meets comfort.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: .w400,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 62,
                    width: 315,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Coffeemenu(),));
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10),
                        ),
                        backgroundColor: Color(0xFFFFFFFF)
                      ),
                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w600,
                          color: Color(0xFF464646),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

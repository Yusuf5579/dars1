import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Tony extends StatefulWidget {
  const Tony({super.key});

  @override
  State<Tony> createState() => _TonyState();
}

class _TonyState extends State<Tony> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          alignment: .center,
          children: [
            Column(
              children: [
                Align(
                  alignment: .topCenter,
                  child: SingleChildScrollView(
                    child: Container(
                      padding: .only(bottom: 10),
                      height: 150,
                      width: .infinity,
                      color: Color(0xFF1BAE76),
                      child: Padding(
                        padding: .only(top: 80, left: 20, right: 20),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 52,
                              width: .infinity,
                              child: Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: Icon(Icons.menu),
                                    color: Colors.white,
                                    iconSize: 32,
                                  ),

                                  Column(
                                    crossAxisAlignment: .start,
                                    children: [
                                      Text(
                                        "Kopi Kap",
                                        style: TextStyle(
                                          fontWeight: .w700,
                                          fontSize: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        "Home",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Padding(
                                    padding: .only(right: 10),
                                    child: IconButton(
                                      onPressed: () {},
                                      icon: Icon(Icons.person_outline_rounded),
                                      color: Colors.white,
                                      iconSize: 32,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Container(
                  height: 1000,
                  width: .infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/map.png'),
                      fit: .cover,
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              child: Container(
                height: 280,
                margin: .symmetric(horizontal: 20),
                width: .infinity,
                padding: .all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(children: [
                  Text('10 minutes left', style: TextStyle(fontWeight: .w600, fontSize: 16),),
                  Row(
                    mainAxisAlignment: .center,
                    spacing: 5,
                    children: [
                      Text('Delivery to', style: TextStyle(color: Colors.grey)),
                      Text('2nd Dood Emi', style: TextStyle(fontWeight: .w600) ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    spacing: 5,
                    children: [
                      Container(height: 4, width: 71, decoration: BoxDecoration(color: Color(0xFF36C07E), borderRadius:BorderRadius.circular(2) ),
                                      ),
                                        Container(height: 4, width: 71, decoration: BoxDecoration(color: Color(0xFF36C07E), borderRadius:BorderRadius.circular(2) ),
                                      ),
                                        Container(height: 4, width: 71, decoration: BoxDecoration(color: Color(0xFF36C07E), borderRadius:BorderRadius.circular(2) ),
                                      ),
                                        Container(height: 4, width: 71, decoration: BoxDecoration(color: Colors.grey, borderRadius:BorderRadius.circular(2) ),
                                      ),

                    ],
                  ),
                  SizedBox(height: 10,),
                    Container(height: 90, width: .infinity, decoration: BoxDecoration(color: Colors.white, borderRadius:BorderRadius.circular(10) , border: .all(color: const Color.fromARGB(255, 208, 206, 206))),
                  padding : EdgeInsets.all(10),

                    child: Row(children: [
                      Image(image: AssetImage('assets/images/deliver.png')),
                      SizedBox(width: 5,),
                      Column(
                        crossAxisAlignment: .start,
                        children: [
                        Text('Rider is on his way'),
                        SizedBox(height: 5,),
                        Text('We deliver your goods to you in\n the shortest possible time.', style: TextStyle(color: Color(0xFF808080)),)
                      ],)
                    ],),
                                      ),
                                      SizedBox(height: 10,),
                   Row(children: [
                    Image(image: AssetImage('assets/images/Tony.png')),
                    SizedBox(width: 5,),
                    Column(children: [
                      Text('Tony Stark',)
                    ],)
                   ],)
                ],),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: .only(left: 30),
        child: SizedBox(
          height: 90,
          width: .infinity,
          child: FloatingActionButton(
            onPressed: () {},

            backgroundColor: Colors.white,
            child: Row(
              children: [
                SizedBox(
                  height: .infinity,
                  width: 90,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      backgroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: Icon(Icons.home_filled, size: 28),
                  ),
                ),
                SizedBox(
                  height: .infinity,
                  width: 90,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      backgroundColor: Color(0xFF1BAE76),
                      elevation: 10,
                    ),
                    child: Icon(Icons.coffee, size: 28),
                  ),
                ),
                SizedBox(
                  height: .infinity,
                  width: 90,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      backgroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: Icon(Icons.favorite_border, size: 28),
                  ),
                ),
                SizedBox(
                  height: .infinity,
                  width: 90,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      backgroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: Icon(Icons.notifications_none, size: 28),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

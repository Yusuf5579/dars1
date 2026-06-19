import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Search2 extends StatefulWidget {
  const Search2({super.key});

  @override
  State<Search2> createState() => _Search2State();
}

class _Search2State extends State<Search2> {
  bool isRed = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            height: 430,
            width: .infinity,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              image: DecorationImage(
                image: AssetImage('assets/images/jgr.png'),
                fit: .cover,
              ),
            ),
            margin: .all(10),
            child: Column(
              children: [
                Padding(
                  padding: .symmetric(horizontal: 10, vertical: 20),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 40,
                          width: 40,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.arrow_back_ios_new, size: 18),
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          setState(() {
                            isRed = !isRed;
                          });
                        },
                        child: Container(
                          height: 40,
                          width: 40,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.favorite,
                            color: isRed ? Colors.red : Colors.grey,
                            size: 25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Container(
                  height: 150,
                  width: .infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.black.withValues(alpha: 0.7),
                  ),
                  child: Stack(
                    clipBehavior: .none,
                    alignment: .center,
                    children: [
                      Positioned(
                        left: 30,
                        top: 20,
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Ecpresso',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: .bold,
                              ),
                            ),
                            Text(
                              'With chocolate',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 232, 229, 229),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 30,
                        bottom: 20,
                        child: Row(
                          children: [
                            Icon(Icons.star_rate, color: Colors.amber),
                            Text(
                              '4.8',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: .w600,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              '(6,098)',
                              style: TextStyle(
                                fontSize: 12,
                                color: const Color.fromARGB(255, 232, 229, 229),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 30,
                        right: 120,
                        child: Column(
                          children: [
                            Icon(
                              Icons.coffee_maker,
                              size: 40,
                              color: Colors.white,
                            ),
                            Text(
                              'coffee',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 232, 229, 229),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 30,
                        right: 30,
                        child: Column(
                          children: [
                            Icon(
                              Icons.water_drop_rounded,
                              size: 40,
                              color: Colors.white,
                            ),
                            Text(
                              'Chocolate',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 232, 229, 229),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        right: 40,
                        child: Text(
                          'medium Roaster',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: .symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Description',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 18,
                    color: const Color.fromARGB(221, 127, 79, 62),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    RichText(
                      text: TextSpan(
                        text:
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit.\nVel tincidunt et uilamcorper eu, vivamus semper \ncommodo........',
                        style: TextStyle(color: Colors.grey),
                        children: [
                          TextSpan(
                            text: 'Read More',
                            style: TextStyle(
                              color: const Color.fromARGB(221, 193, 113, 84),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                Text('Choice of Chocolate',style: TextStyle(fontSize: 18, fontWeight: .bold),),
               SizedBox(height: 10,),
               SingleChildScrollView( scrollDirection: .horizontal,
                 child: Row(children: [
                  SizedBox( height: 30, width: 150,
                    child: ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(backgroundColor:  const Color.fromARGB(221, 193, 113, 84), foregroundColor: Colors.white),
                     child: Text('White Chocolate', style: TextStyle(fontSize: 12, fontWeight: .w600, ), )),
                     
                  ), SizedBox( height: 30, width: 150,
                    child: OutlinedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(side: BorderSide( color: const Color.fromARGB(221, 193, 113, 84)), foregroundColor: Colors.black),
                     child: Text('Milk Chocolate', style: TextStyle(fontSize: 12, fontWeight: .w600, ), )),
                     
                  ), SizedBox( height: 30, width: 150,
                    child: OutlinedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom( foregroundColor: Colors.black, side: BorderSide( color: const Color.fromARGB(221, 193, 113, 84))),
                     child: Text('Dark Chocolate', style: TextStyle(fontSize: 12, fontWeight: .w600, ), )),
                     
                  )
                 ],),
               )
              ],
            

            ),
          ),
        ],
      ),
    );
  }
}

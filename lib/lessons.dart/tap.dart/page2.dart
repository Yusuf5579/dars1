import 'package:dars1/lessons.dart/tap.dart/page1.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Center(
        child: Container(
                      height: 800,
                      width: 350,
                      margin: .only(left: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 350,
                            width: 350,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              image: DecorationImage(
                                image: AssetImage('assets/images/home.jpg'),
                                fit: .cover,
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Align(
                              alignment: .topLeft,
                              child: Padding(
                                padding: .only(top: 33, left: 20),
                                child: IconButton(onPressed: () {
                                      Navigator.pop(context);
                                    }, icon: Icon(Icons.arrow_back),),
                                  
                                
                              ),
                            ),
                          ),
                          Center(
                            child: SizedBox(
                              height: 400,
                              width: 290,
              
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Padding(
                                    padding: .only(top: 25),
                                    child: Text(
                                      '22 June 2020',
              
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Minimalist neutral home office',
                                    style: TextStyle(
                                      fontWeight: .bold,
                                      fontSize: 30,
                                    ),
                                  ),
                                  Padding(
                                    padding: .only(top: 5),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          size: 20,
                                          color: Colors.amberAccent,
                                        ),
                                        Icon(
                                          Icons.star,
                                          size: 20,
                                          color: Colors.amberAccent,
                                        ),
                                        Icon(
                                          Icons.star,
                                          size: 20,
                                          color: Colors.amberAccent,
                                        ),
                                        Icon(
                                          Icons.star,
                                          size: 20,
                                          color: Colors.amberAccent,
                                        ),
                                        Icon(
                                          Icons.star,
                                          size: 20,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: .only(top: 30),
                                    child: Text(
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum rutrum euismod pellentesque. Proin sit amet augue justo, maximus convallis dignissim et, venenatis quis turpis. Morbi ornare magna nec, in ornare tellus, iaculis quis. Sed in commodo lorem, ac sollicitudin ligula.',
                                      style: TextStyle(
                                        fontWeight: .bold,
                                        color: const Color.fromARGB(
                                          255,
                                          105,
                                          104,
                                          104,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: .only(top: 30),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundImage: AssetImage(
                                            'assets/images/klayv.jpg',
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Text(
                                              'Posted by',
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                            Text(
                                              'Klayv Vilkinson',
                                              style: TextStyle(fontWeight: .bold),
                                            ),
                                          ],
                                        ),
                                       Padding(
                                         padding: .only(left: 30),
                                         child: OutlinedButton.icon(onPressed: () {
                                          print('follow');
                                         }, 
                                         style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(3)
                                          ),
                                          foregroundColor: Colors.blue,
                                          side: BorderSide(color: Colors.blue),
                                          minimumSize: Size(0, 35)
                                         ),
                                         label: 
                                         Text('Follow'), 
                                         icon: Icon(Icons.add)
                                                                           
                                         ),
                                       ),
                                       
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            height: 5,
                            width: 170,
                            margin: .only(top: 20),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),
                    ),
      ),
                );
  }
}
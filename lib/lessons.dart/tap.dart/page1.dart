import 'package:dars1/lessons.dart/tap.dart/page2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 800,
          width: 350,

          margin: .only(left: 25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: .only(left: 20, top: 27),
                    child: SizedBox(
                      height: 30,
                      width: 30,
                      child: InkWell(
                        onTap: () {
                          print('search');
                        },

                        child: Icon(Icons.search),
                      ),
                    ),
                  ),

                  Padding(
                    padding: .only(left: 210, top: 34),
                    child: CircleAvatar(
                      radius: 15,
                      backgroundImage: AssetImage('assets/images/rasm.jpg'),
                    ),
                  ),
                  Padding(
                    padding: .only(left: 10, top: 27),
                    child: SizedBox(
                      height: 30,
                      width: 30,
                      child: InkWell(
                        onTap: () {
                          print('more');
                        },

                        child: Icon(Icons.more_horiz),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: .only(top: 45),
                child: SizedBox(
                  height: 100,
                  width: 300,
                  child: Text(
                    'Beautiful quarantine home offices',
                    style: TextStyle(fontWeight: .bold, fontSize: 26),
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: .only(left: 20),
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage("assets/images/Flower2.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: .only(left: 10),
                        child: Column(
                          mainAxisAlignment: .start,
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              '22 June 2020',

                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: .bold,
                              ),
                            ),
                            Text(
                              'Warm plants based',
                              style: TextStyle(fontWeight: .bold),
                            ),
                            Text(
                              'decoration designer office',
                              style: TextStyle(fontWeight: .w900),
                            ),
                            Row(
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
                                  color: Colors.amberAccent,
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 10,
                                  backgroundImage: AssetImage(
                                    'assets/images/Ronaldo.jpg',
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Ronaldo',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .only(top: 25),
                    child: Row(
                      children: [
                        Padding(
                          padding: .only(left: 20),
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage("assets/images/room.jpg"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: .only(left: 10),
                          child: Column(
                            mainAxisAlignment: .start,
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                '22 June 2020',

                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: .bold,
                                ),
                              ),
                              Text(
                                'MInimalist neutral home',
                                style: TextStyle(fontWeight: .bold),
                              ),
                              Text(
                                'office',
                                style: TextStyle(fontWeight: .w900),
                              ),
                              Row(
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
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 10,
                                    backgroundImage: AssetImage(
                                      'assets/images/Keanu.jpg',
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'Keanu Reeves',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: .only(top: 25),
                    child: Row(
                      children: [
                        Padding(
                          padding: .only(left: 20),
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage("assets/images/dark.jpg"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: .only(left: 10),
                          child: Column(
                            mainAxisAlignment: .start,
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                '22 June 2020',

                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: .bold,
                                ),
                              ),
                              Text(
                                'Dark and intimate novelist',
                                style: TextStyle(fontWeight: .bold),
                              ),
                              Text(
                                'and actor office',
                                style: TextStyle(fontWeight: .w900),
                              ),
                              Row(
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
                                    color: Colors.amberAccent,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 10,
                                    backgroundImage: AssetImage(
                                      'assets/images/Samuel.jpg',
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'Samuel I Jackson',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: .only(top: 25),
                    child: Row(
                      children: [
                        Padding(
                          padding: .only(left: 20),
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage("assets/images/Simple2.jpg"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: .only(left: 10),
                          child: Column(
                            mainAxisAlignment: .start,
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                '22 June 2020',

                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: .bold,
                                ),
                              ),
                              Text(
                                'Simple outside view office',
                                style: TextStyle(fontWeight: .bold),
                              ),
                              Text(
                                'from non-fiction author',
                                style: TextStyle(fontWeight: .w900),
                              ),
                              Padding(
                                padding: .only(top: 0),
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
                                      color: Colors.grey,
                                    ),
                                    Icon(
                                      Icons.star,
                                      size: 20,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 10,
                                    backgroundImage: AssetImage(
                                      'assets/images/Morgan.jpg',
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'Morgan Freeman',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: .only(top: 40),
                    child: Container(
                      height: 5,
                      width: 170,
                      margin: .only(top: 25),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: .endDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(20.0),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Page2();
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
  // Navigator.pushReplacement(
  //                   context,
  //                   MaterialPageRoute(builder: (context) => Page2()),
  //                 );
  //                 Navigator.pushAndRemoveUntil(
  //                   context,
  //                   MaterialPageRoute(builder: (context) => Page2()),
  //                 );
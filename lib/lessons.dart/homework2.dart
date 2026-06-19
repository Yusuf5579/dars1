import 'package:flutter/material.dart';

class Homework2 extends StatelessWidget {
  const Homework2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 1000,
          width: 900,
          color: const Color.fromARGB(51, 102, 102, 102),
          child: SingleChildScrollView( scrollDirection: .horizontal,
            
            child: Row(
              children: [
                Container(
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
                              backgroundImage: AssetImage(
                                'assets/images/rasm.jpg',
                              ),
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
                                      image: AssetImage(
                                        "assets/images/Flower2.jpg",
                                      ),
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
                                        image: AssetImage(
                                          "assets/images/room.jpg",
                                        ),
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
                                        image: AssetImage(
                                          "assets/images/dark.jpg",
                                        ),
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
                                        image: AssetImage(
                                          "assets/images/Simple2.jpg",
                                        ),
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
            
                Padding(
                  padding: .only(left: 70),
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
                              child: SizedBox(
                                height: 30,
                                width: 30,
                                child: InkWell(
                                  onTap: () {
                                    print('orqaga');
                                  },
                                  child: Icon(Icons.arrow_back_ios),
                                ),
                              ),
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
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}

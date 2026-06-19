
import 'package:flutter/material.dart';

class Homework extends StatelessWidget {
  const Homework({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 1000,
          width: 900,
          color: const Color.fromARGB(51, 102, 102, 102),
          child: Row(
            children: [
              Padding(
                padding: .only(top: 50),
                child: Container(
                  height: 700,
                  width: 250,
                  margin: .only(left: 70, bottom: 322),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 168, 5, 26),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: .only(top: 20, left: 10),
                            child: SizedBox(
                              height: 30,
                              width: 30,
                              child: IconButton(
                                onPressed: () {},
                                style: IconButton.styleFrom(
                                  foregroundColor: Colors.white,
                                ),
                                icon: Icon(Icons.arrow_back),
                                padding: .zero,
                              ),
                            ),
                          ),
                          Padding(
                            padding: .only(top: 20, left: 170),
                            child: SizedBox(
                              height: 30,
                              width: 30,
                              child: IconButton(
                                onPressed: () {},
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.white,
                                ),
                                icon: Icon(Icons.menu),
                                padding: .zero,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: .only(left: 20, top: 20),
                        child: Text(
                          'PROTEIN',
                          style: TextStyle(
                            fontWeight: .w100,
                            color: const Color.fromARGB(255, 194, 189, 189),
                            fontSize: 10,
                          ),
                        ),
                      ),
                      Padding(
                        padding: .only(left: 20),
                        child: Text(
                          'SYNTHA-6',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: .bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Padding(
                        padding: .only(left: 20, top: 20),
                        child: Text(
                          '22g',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: .bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Padding(
                        padding: .only(left: 20),
                        child: Text(
                          'PROTEIN PER SCOOP',
                          style: TextStyle(
                            fontWeight: .w100,
                            color: const Color.fromARGB(255, 194, 189, 189),
                            fontSize: 10,
                          ),
                        ),
                      ),
                      Container(
                        height: 260,
                        width: 250,
                        margin: .only(top: 117),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: .topCenter,
                          children: [
                            Positioned(
                              top: -100,
                              child: SizedBox(
                                height: 200,
                                width: 120,
                                child: Image(
                                  image: AssetImage(
                                    'assets/images/protein2.png',
                                  ),

                                  fit: .cover,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Padding(
                                  padding: .only(top: 120, left: 20),
                                  child: Column(
                                    children: [
                                      Text(
                                        'Ultra-Premium ',
                                        style: TextStyle(
                                          fontWeight: .bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        'Protein Power ',
                                        style: TextStyle(
                                          fontWeight: .bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: .only(top: 12, left: 26),
                                  child: SizedBox(
                                    height: 30,
                                    width: 120,
                                    child: ElevatedButton.icon(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color.fromARGB(
                                          255,
                                          32,
                                          31,
                                          31,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: .only(
                                            topRight: Radius.circular(0),
                                            bottomRight: Radius.circular(0),
                                            topLeft: Radius.circular(20),
                                            bottomLeft: Radius.circular(20),
                                          ),
                                        ),
                                      ),
                                      label: Text(
                                        'Add to cart',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                      icon: Icon(
                                        Icons.done,
                                        color: Colors.white,
                                      ),
                                      iconAlignment: .end,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: .only(top: 180),
                              child: SizedBox(
                                height: 50,
                                width: 210,
                                child: Text(
                                  'SYNTHA-6 is an ultra-premium protein powder with 22g protein per serving and is our best-tasting protein on the market.',
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: const Color.fromARGB(
                                      255,
                                      131,
                                      127,
                                      127,
                                    ),
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Stack(
               clipBehavior: Clip.none,

                children: [ Container(
                  height: 561,
                  width: 250,
                  margin: .only(left: 70, bottom: 20, ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: .only(top: 30, left: 20, bottom: 50),
                        child: Row(
                          children: [
                            SizedBox(
                              height: 30,
                              width: 30,
                              child: IconButton(
                                onPressed: () {},
                                style: IconButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    2,
                                    1,
                                    1,
                                  ),
                                ),
                                icon: Icon(Icons.menu, color: Colors.white),
                                padding: .zero,
                              ),
                            ),
                            Padding(
                              padding: .only(left: 45, right: 45),
                              child: Text(
                                'Category',
                                style: TextStyle(fontWeight: .bold),
                              ),
                            ),
                            SizedBox(
                              height: 30,
                              width: 30,
                              child: IconButton(
                                onPressed: () {},
                                style: IconButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    2,
                                    1,
                                    1,
                                  ),
                                ),
                                icon: Icon(
                                  Icons.shopify_sharp,
                                  color: Colors.white,
                                ),
                                padding: .zero,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: .only(left: 40),
                        child: Row(
                          spacing: 20,
                          children: [
                            SizedBox(
                              height: 20,
                              width: 45,
                              child: ElevatedButton.icon(
                                onPressed: () {},
                
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey,
                                  foregroundColor: Colors.black,
                                  padding: .zero,
                                ),
                
                                label: Text('GM', style: TextStyle(fontSize: 12)),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                              width: 40,
                              child: ElevatedButton.icon(
                                onPressed: () {},
                
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    4,
                                    2,
                                    2,
                                  ),
                                  foregroundColor: const Color.fromARGB(
                                    255,
                                    254,
                                    253,
                                    253,
                                  ),
                                  padding: .zero,
                                ),
                
                                label: Text(
                                  'BSN',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                              width: 40,
                              child: ElevatedButton.icon(
                                onPressed: () {},
                
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey,
                                  foregroundColor: Colors.black,
                                  padding: .zero,
                                ),
                
                                label: Text(
                                  'LAB',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                
                      Stack(
                        clipBehavior: Clip.none,
                        alignment: .bottomCenter,
                        children: [
                          Container(
                            height: 300,
                            width: 165,
                            margin: .only(top: 30),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 168, 5, 26),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Padding(
                                  padding: .only(top: 25, left: 20),
                                  child: Text(
                                    'Protein',
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        255,
                                        194,
                                        189,
                                        189,
                                      ),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: .only(left: 20, bottom: 30),
                                  child: Text(
                                    'SYNTHA-6 Cold Stone Creamery',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: .w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Center(
                                      child: Container(
                                        height: 120,
                                        width: 70,
                                        color:const Color.fromARGB(255, 168, 5, 26), 
                                         child: Image(
                                          image: AssetImage('assets/images/protein2.png'),
                                          fit: .cover,
                                        ),
                                      ),
                                    ),
                                
                              ],
                            ),
                          ),
                
                          Positioned(
                                  bottom: -25,
                                  child: CircleAvatar(
                                    radius: 30,
                                    backgroundColor: Colors.white,
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.black,
                                      foregroundColor: Colors.white,
                                      child: Icon(Icons.arrow_downward_outlined),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                      Padding(
                        padding: .only(top: 50),
                        child: Row(
                        spacing: 10,
                          mainAxisAlignment: .center,
                          children: [
                            Icon(Icons.circle,size: 8,),
                            Icon(Icons.circle,size: 8,color: Colors.grey,),
                            Icon(Icons.circle,size: 8,color: Colors.grey),
                            Icon(Icons.circle,size: 8,color: Colors.grey),
                            Icon(Icons.circle,size: 8,color: Colors.grey),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                 Positioned(right: -150, bottom: 120,
                   child: Stack(
                          clipBehavior: Clip.none,
                          alignment: .bottomCenter,
                          children: [
                            Opacity( opacity: 0.8,
                              child: Container(
                                height: 300,
                                width: 165,
                                margin: .only(top: 30),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 168, 5, 26),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Padding(
                                      padding: .only(top: 25, left: 20),
                                      child: Text(
                                        'PRE-WORKOUT/ENERGY',
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            194,
                                            189,
                                            189,
                                          ),
                                          fontSize: 8,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: .only(left: 20, bottom: 50),
                                      child: Text(
                                        'ENDORUSH',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: .w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Container(
                                        height: 150,
                                        width: 90,
                                        color:const Color.fromARGB(255, 168, 5, 26), 
                                         child: Image(
                                          image: AssetImage('assets/images/end.png'),
                                          fit: .cover,
                                        ),
                                      ),
                                    ),
                                    
                                  ],
                                ),
                              ),
                            ),
                                   
                            Positioned(
                                    bottom: -25,
                                    child: CircleAvatar(
                                      radius: 30,
                                      backgroundColor: const Color.fromARGB(51, 102, 102, 102),
                                      child: CircleAvatar(
                                        radius: 20,
                                        backgroundColor: Colors.black,
                                        foregroundColor: Colors.white,
                                        child: Icon(Icons.arrow_downward_outlined),
                                      ),
                                    ),
                                  ),
                   
                          ]
                   ),
                 ),

                ]
              ),
          
            ],
          ),
        ),
      ),
    );
  }
}
  // CircleAvatar(
  //                               radius: 30,
  //                               backgroundColor: Colors.white,
  //                               child: CircleAvatar(
  //                                 radius: 20,
  //                                 backgroundColor: Colors.black,
  //                                 foregroundColor: Colors.white,
  //                                 child: Icon(Icons.arrow_downward_outlined),
  //                               ),
  //                                                          ),
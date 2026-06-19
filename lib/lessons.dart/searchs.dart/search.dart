

import 'package:dars1/lessons.dart/field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  bool isBrown = false;
  bool isBrown1 = false;
   bool isBrown2 = false;
    bool isBrown3 = false;
    String ism = 'Espresso';
     String ism1 = 'Latte';
      String ism2 = 'Cappucino';
       String ism3 = 'Cafetiere';

   
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 248, 248),
      body: Padding(
        padding: .symmetric(horizontal: 20, vertical: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(
                height: 30,
                width: 30,
                child: Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    Container(
                      height: 12,
                      width: 12,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(221, 193, 113, 84),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    Container(
                      height: 12,
                      width: 12,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(221, 193, 113, 84),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    Container(
                      height: 12,
                      width: 12,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(221, 193, 113, 84),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    Container(
                      height: 12,
                      width: 12,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(221, 193, 113, 84),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Find the best \nCoffee to your taste',
                style: TextStyle(fontWeight: .w900, fontSize: 26),
              ),
              SizedBox(height: 40),
              Row(
                children: [
                  SizedBox(
                    width: 250,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 234, 229, 229),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 223, 221, 221),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 234, 229, 229),
                          ),
                        ),

                        prefixIcon: Icon(
                          CupertinoIcons.search,
                          color: Colors.grey,
                        ),

                        hintText: 'Find your coffee...',
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  Spacer(),
                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(23),
                        topRight: Radius.circular(23),
                        bottomRight: Radius.circular(23),
                        bottomLeft: Radius.circular(13),
                      ),
                      color: const Color.fromARGB(221, 193, 113, 84),
                    ),
                    child: Icon(
                      Icons.tune_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  mainAxisAlignment: .start,
                  spacing: 30,
                  children: [
                    InkWell(onTap:  () {
                      if (  isBrown&isBrown1&isBrown3==false) {
                        
                      }
                      setState(() {
                        isBrown2=false;
                        isBrown=true;
                        isBrown1=false;
                        isBrown3=false;

                      });},
                      child: Column(
                        spacing: 2,
                        children: [
                          Text(
                            'Espresso',
                            style: TextStyle(
                              color: isBrown ? const Color.fromARGB(221, 193, 113, 84): Colors.black,
                              fontWeight: .w600,
                              fontSize: 16,
                            ),
                          ),
                          Icon(
                            Icons.circle,
                            size: 16,
                            color: isBrown ? const Color.fromARGB(221, 193, 113, 84) : const Color.fromARGB(255, 249, 248, 248),
                          ),
                        ],
                      ),
                    ),
                    InkWell(onTap:  () {
                      if (  isBrown&isBrown2&isBrown3==false) {
                        
                      }
                      setState(() {
                        isBrown2=false;
                        isBrown=false;
                        isBrown1=true;
                        isBrown3=false;

                      });},
                      child: Column(
                        children: [
                          Text(
                            'Latte',
                            style: TextStyle(fontWeight: .w600, fontSize: 16, color:isBrown1? const Color.fromARGB(221, 193, 113, 84): Colors.black,),
                          ),
                          Icon(
                            Icons.circle,
                            size: 16,
                            color: isBrown1 ?  const Color.fromARGB(221, 193, 113, 84) : const Color.fromARGB(255, 249, 248, 248),
                          ),
                        ],
                      ),
                    ),
                    InkWell( onTap:  () {
                      if (  isBrown&isBrown1&isBrown3==false) {
                        
                      }
                      setState(() {
                        isBrown2=true;
                        isBrown=false;
                        isBrown1=false;
                        isBrown3=false;

                      });},
                      child: Column(
                        children: [
                          Text(
                            'Cappuccino',
                            style: TextStyle(fontWeight: .w600, fontSize: 16,color:isBrown2? const Color.fromARGB(221, 193, 113, 84): Colors.black,),
                          ),
                          Icon(
                            Icons.circle,
                            size: 16,
                            color: isBrown2 ? const Color.fromARGB(221, 193, 113, 84) : const Color.fromARGB(255, 249, 248, 248),
                          ),
                        ],
                      ),
                    ),
                    InkWell(onTap:  () {
                      if (  isBrown&isBrown1&isBrown3==false) {
                        
                      }
                      setState(() {
                        isBrown2=false;
                        isBrown=false;
                        isBrown1=false;
                        isBrown3=true;

                      });},
                      child: Column(
                        children: [
                          Text(
                            'Cafetiere',
                            style: TextStyle(fontWeight: .w600, fontSize: 16,color:isBrown3? const Color.fromARGB(221, 193, 113, 84): Colors.black,),
                          ),
                          Icon(
                            Icons.circle,
                            size: 16,
                            color: isBrown3 ?  const Color.fromARGB(221, 193, 113, 84) : const Color.fromARGB(255, 249, 248, 248),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: .spaceAround,
                children: [
                  Container(
                    height: 250,
                    width: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Container(
                          height: 130,
                          width: 130,
                          margin: .symmetric(horizontal: 15, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            image: DecorationImage(
                              image: AssetImage('assets/images/fee.png'),
                              fit: .cover,
                            ),
                          ),
                          alignment: .topRight,
                          child: Container(
                            height: 25,
                            width: 65,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(30),
                                bottomLeft: Radius.circular(30),
                              ),
                            ),
                            child: Row( mainAxisAlignment: .center,
                              children: [
                              Icon(Icons.star_rate_rounded,color: Colors.orange, size: 22,),
                              Text('4.5', style: TextStyle(color: Colors.white, fontWeight: .w600),)
                            ],),
                          ),
                        ),
                 
                        Padding(
                          padding: .only(left: 10),
                          child: Column(
                            children: [
                              Text('Espresso', style: TextStyle(color:  const Color.fromARGB(221, 193, 113, 84), fontSize: 18, fontWeight: .w600),),
                              Text('with Oa t Milk', style: TextStyle(color:  const Color.fromARGB(221, 193, 113, 84), fontSize: 12, fontWeight: .w400),),
                            ],
                          ),
                        ),
                        Padding(
                          padding: .only(left: 10, ),
                          child: Row( 
                            children:  [
                            Text("\$", style: TextStyle(color: const Color.fromARGB(221, 193, 113, 84), fontWeight: .w600, fontSize: 18),),
                            SizedBox(width: 2,),
                             Text("4.20", style: TextStyle( fontWeight: .w600, fontSize: 18),),
                             Spacer(),
                             Container(height: 57, width: 57, decoration: BoxDecoration(color:  const Color.fromARGB(221, 193, 113, 84), borderRadius: BorderRadius.only(topLeft: Radius.circular(30), bottomRight: Radius.circular(30))), child: Icon(Icons.add, size: 26, color: Colors.white,),)

                          ],
                          ),
                        ),
                      ],
                    ),
                  ),
  Container(
                    height: 250,
                    width: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Container(
                          height: 130,
                          width: 130,
                          margin: .symmetric(horizontal: 15, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            image: DecorationImage(
                              image: AssetImage('assets/images/faa.png'),
                              fit: .cover,
                            ),
                          ),
                          alignment: .topRight,
                          child: Container(
                            height: 25,
                            width: 65,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(30),
                                bottomLeft: Radius.circular(30),
                              ),
                            ),
                            child: Row( mainAxisAlignment: .center,
                              children: [
                              Icon(Icons.star_rate_rounded,color: Colors.orange, size: 22,),
                              Text('4.5', style: TextStyle(color: Colors.white, fontWeight: .w600),)
                            ],),
                          ),
                        ),
                 
                        Padding(
                          padding: .only(left: 10),
                          child: Column(
                            children: [
                              Text('Espresso', style: TextStyle(color:  const Color.fromARGB(221, 193, 113, 84), fontSize: 18, fontWeight: .w600),),
                              Text('withMilk', style: TextStyle(color:  const Color.fromARGB(221, 193, 113, 84), fontSize: 12, fontWeight: .w400),),
                            ],
                          ),
                        ),
                        Padding(
                          padding: .only(left: 10, ),
                          child: Row( 
                            children:  [
                            Text("\$", style: TextStyle(color: const Color.fromARGB(221, 193, 113, 84), fontWeight: .w600, fontSize: 18),),
                            SizedBox(width: 2,),
                             Text("4.20", style: TextStyle( fontWeight: .w600, fontSize: 18),),
                             Spacer(),
                             Container(height: 57, width: 57, decoration: BoxDecoration(color:  const Color.fromARGB(221, 193, 113, 84), borderRadius: BorderRadius.only(topLeft: Radius.circular(30), bottomRight: Radius.circular(30))), child: Icon(Icons.add, size: 26, color: Colors.white,),)

                          ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
             
              Text('Special for you', style: TextStyle(color: const Color.fromARGB(221, 127, 79, 62),fontSize: 24, fontWeight: .w600 ),),
             SizedBox(height: 20,),
              Container(height:150, width: .infinity, margin:.symmetric(horizontal: 10), decoration: BoxDecoration(color:   const Color.fromARGB(221, 193, 113, 84), borderRadius: BorderRadius.circular(30),),
             padding: .all(10),
              child: Row(children: [
                Container(height: 130, width: 130, decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/qee.png'), fit:.cover,), borderRadius: BorderRadius.circular(30)
                
                ),),
                 SizedBox(width: 16,),
                 Text('Special mixedd \nandbrewed whivh \nyou must try', style: TextStyle(color: Colors.white, fontSize: 20,),)

              ],),
              )
            ],
          ),
        ),
      ),
    );
  }
}

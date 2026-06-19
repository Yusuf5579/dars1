import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/delivery.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Coffee extends StatefulWidget {
  const Coffee({super.key});

  @override
  State<Coffee> createState() => _CoffeeState();
}
bool rang = true;
bool rang1 = true;
bool rang2 = true;
class _CoffeeState extends State<Coffee> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 134,
              width: .infinity,
              color: Color(0xFF1BAE76),
              child: Padding(
                padding: .symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 70,),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: IconButton.styleFrom(
                            foregroundColor: Colors.white,
                            iconSize: 24,
                          ),
                          icon: Icon(Icons.arrow_back_ios_new),
                        ),
                        Text(
                          'Detail',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        IconButton(
                          onPressed: () {},
                          style: IconButton.styleFrom(
                            iconSize: 24,
                            foregroundColor: Colors.white,
                          ),
                          icon: Icon(Icons.favorite_outline_rounded),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Image(image: AssetImage('assets/images/Rectangle.png')),
            ),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: SizedBox(
                height: 100,
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      "Cappuccino",
                      style: TextStyle(color: Colors.black, fontSize: 22),
                    ),
                    Text('Chairo', style: TextStyle(color: Color(0xFF464646))),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        
                        Row(
                          children: [
                            Icon(Icons.star_rate_rounded, color: Color(0xFFFBBE21)),
                        Text(
                          '5.0',
                          style: TextStyle(fontSize: 16, fontWeight: .w600),
                        ),
                        SizedBox(width: 5),
                        Text(
                          '(230)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF808080),
                          ),
                        ),
                          ],
                        ),
                        Row(
                          children: [
                            SizedBox(
                              height: 44,
                              width: 44,
                              child: IconButton( onPressed: () {},
                              icon: Icon( Icons.table_bar_outlined,),
                                color: Color(0xFF1BAE76), 
                              ),
                            ),
                              SizedBox(
                              height: 44,
                              width: 44,
                              child: IconButton( onPressed: () {},
                              icon: Icon( Icons.bookmarks_sharp,),
                                color: Color(0xFF1BAE76), 
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: .symmetric(horizontal: 20),
              child: SizedBox( height: 300, width: .infinity,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text('Description', style: TextStyle(fontSize: 16, fontWeight: .w600),),
                     Text('A cappuccino is an approximately 150 ml (5 oz) \n beverage, with 25 ml of espresso coffee and ', 
                     style: TextStyle(color: Color(0xFF9B9B9B)),),
                      Row(
                        children: [
                          Text('85ml of fresh milk the fo.. ', 
                                               style: TextStyle(color: Color(0xFF9B9B9B)),),
                     InkWell(onTap: () {},
                     child: Text('Read More', style: TextStyle(color: Color(0xFF1BAE76)),),
                     ),
                        ],
                      ),
                      Padding(
                        padding: .only(top: 20),
                        child: Text('Size', style: TextStyle(fontSize: 16, fontWeight: .w600),),
                      ),
                   Padding(
                     padding: .only(top: 10),
                     child: Row( 
                      spacing: 10,
                      children: [
                      SizedBox( height: 43 , width: 103,
                        child: OutlinedButton(onPressed: () {
                         
                          setState(() {
                            rang = !rang;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                           backgroundColor: rang ? Colors.white : Colors.black,
                          foregroundColor: rang ? Colors.black : Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                        ),
                         child: Text('S'))),
                           SizedBox( height: 43 , width: 103,
                        child: OutlinedButton(onPressed: () {
                            setState(() {
                            rang1= !rang1;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                           backgroundColor: rang1 ? Colors.white : Colors.black,
                          foregroundColor: rang1 ? Colors.black : Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                        ),
                         child: Text('M'))),
                           SizedBox( height: 43 , width: 103,
                        child: OutlinedButton(onPressed: () {
                            setState(() {
                            rang2 = !rang2;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                           backgroundColor: rang2 ? Colors.white : Colors.black,
                          foregroundColor: rang2 ? Colors.black : Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                        ),
                         child: Text('L')))
                     ],),
                   ),
                   Padding(
                     padding: .only(top: 20),
                     child: Text('Price',style: TextStyle(color: Color(0xFF9B9B9B) ),),
                   ),
                   Row( mainAxisAlignment: .spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text('₱ 64.53', style: TextStyle(color: Color(0xFF1BAE76,),fontSize: 18, fontWeight: .w600),),
                        ],
                      ),
                      SizedBox( height: 50, width: 150,
                        child: ElevatedButton(onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder:(context) =>  Delivery(), ));
                        } , 
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1BAE76),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                        ) ,
                        child: Text('Buy Now')),
                      )
                    ],
                   ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

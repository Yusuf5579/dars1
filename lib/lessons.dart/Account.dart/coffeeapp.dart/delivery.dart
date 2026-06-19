import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Delivery extends StatefulWidget {
  const Delivery({super.key});

  @override
  State<Delivery> createState() => _DeliveryState();
}

class _DeliveryState extends State<Delivery> {
  bool rang = true;
  bool rang2 = true;
  bool rang3 = true;
  int son = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 211, 210, 210),
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          alignment: .bottomCenter,
          children: [
            Column(
              children: [
                Align(
                  alignment: .topCenter,
                  child: SingleChildScrollView(
                    child: Container(
                      height: 340,
                      width: .infinity,
                      color: Color(0xFF1BAE76),
                      child: Align(
                        alignment: .topLeft,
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
                                        icon: Icon(
                                          Icons.person_outline_rounded,
                                        ),
                                        color: Colors.white,
                                        iconSize: 32,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 30),
                              Container(
                                height: 49,
                                width: 344,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: .only(left: 5),
                                      child: SizedBox(
                                        height: 39,
                                        width: 167,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            setState(() {
                                              rang = true;
                                            });
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: rang
                                                ? Color(0xFF1BAE76)
                                                : Colors.white,
                                            foregroundColor: rang
                                                ? Colors.white
                                                : Colors.black,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    10,
                                                  ),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            'Deliver',
                                            style: TextStyle(
                                              fontWeight: .w600,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 39,
                                      width: 167,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          setState(() {
                                            rang = false;
                                          });
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: rang
                                              ? Colors.white
                                              : Color(0xFF1BAE76),
                                          foregroundColor: rang
                                              ? Colors.black
                                              : Colors.white,
                                          elevation: 0,

                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  10,
                                                ),
                                          ),
                                        ),
                                        child: Text(
                                          'Pick up',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: .w600,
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
                    ),
                  ),
                ),
                Padding(
                  padding: .only(top: 120),
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.all(10),
                      height: 485,
                      width: 344,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          SizedBox(
                            height: 54,
                            width: 315,
                            child: Row(
                              children: [
                                Image(
                                  image: AssetImage('assets/images/love2.png'),
                                ),
                                SizedBox(width: 5),
                                Column(
                                  mainAxisAlignment: .center,
                                  children: [
                                    Text(
                                      'Cappucino',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: .w600,
                                      ),
                                    ),
                                    Text(
                                      'with Chocolate',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF9B9B9B),
                                      ),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                SizedBox(
                                  height: 25,
                                  width: 25,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      if (son > 1) {
                                        setState(() {
                                          son--;
                                        });
                                      }
                                    },
                                    style: OutlinedButton.styleFrom(
                                      padding: .zero,
                                      iconColor: rang3
                                          ? Color(0xFFEAEAEA)
                                          : Colors.black,
                                      side: BorderSide(
                                        color: Color(0xFFEAEAEA),
                                      ),
                                    ),
                                    label: Icon(Icons.remove),
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(son.toString()),
                                SizedBox(width: 5),
                                SizedBox(
                                  height: 25,
                                  width: 25,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      if (son < 1000) {
                                        setState(() {
                                          son++;
                                          rang2 = true;
                                        });
                                      }
                                    },
                                    style: OutlinedButton.styleFrom(
                                      padding: .zero,
                                      iconColor: rang2
                                          ? Colors.black
                                          : Color(0xFFEAEAEA),
                                      side: BorderSide(
                                        color: Color(0xFFEAEAEA),
                                      ),
                                    ),
                                    label: Icon(Icons.add, size: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 5,
                            width: 315,
                            color: Color(0xFFEAEAEA),
                          ),
                          SizedBox(height: 10),
                          SizedBox(
                            height: 56,
                            width: 324,
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Color(0xFFEAEAEA)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    10,
                                  ),
                                ),
                              ),
                              label: Row(
                                children: [
                                  Image(
                                    image: AssetImage(
                                      'assets/images/discount.png',
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    '1 Discount is applied',
                                    style: TextStyle(fontWeight: .w600),
                                  ),
                                  Spacer(),
                                  Icon(Icons.arrow_forward_ios),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Padding(
                            padding: .only(left: 3),
                            child: Text(
                              'Payment Summary',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: .w600,
                                color: Color(0xFF2F2D2C),
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Container(
                            height: 190,
                            width: 324,
                            color: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 3),
                            child: Column(children: [
                              Row(children: [
                                Text('Price', style: TextStyle(fontSize: 16,color:Color(0xFF2F2D2C ),)),
                                Spacer(),
                                Text('₱ 64.53', style: TextStyle(fontSize: 16, fontWeight: .w400),)
                              ],),
                              SizedBox(height: 30,),
                               Row(children: [
                                Text('Delivery Fee', style: TextStyle(fontSize: 16,color:Color.fromARGB(255, 74, 71, 70),fontWeight: .w600)),
                                Spacer(),
                                 Text('₱ 30.00', style: TextStyle(fontSize: 16, fontWeight: .w400, decoration: TextDecoration.lineThrough, color:Color(0xFF2F2D2C ) ),),
                                Text('₱ 10.00', style: TextStyle(fontSize: 16, fontWeight: .w400),)
                              ],),
                              SizedBox(height: 20,),
                               Container(
                            height: 1,
                            width: 315,
                            color: Color(0xFFEAEAEA),
                          ),
                              SizedBox(height: 20,),

                               Row(children: [
                                Text('Total Payment', style: TextStyle(fontSize: 16,color:Color.fromARGB(255, 74, 71, 70),fontWeight: .w600)),
                                Spacer(),
                                Text('₱ 74.53', style: TextStyle(fontSize: 16, fontWeight: .w400),)
                              ],),
                            ],
                          ),
                          ),
                              SizedBox(height: 25,width: 324,

                              child:  Row(
                                  children: [
                                    Image(image: AssetImage('assets/images/moneys.png')),
                                
                                    SizedBox(width: 8,),
                                    Container(height: 24, width: 116,decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Color(0xFFF6F6F6)),
                                    child: Padding(
                                      padding: .symmetric(horizontal: 3),
                                      child: Row(
                                        children: [
                                          Container(height: 24, width: 50,decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Color(0xFF1BAE76)),
                                          alignment: .center,
                                          child: Text('Cash', style: TextStyle(color: Colors.white,
                                          ),) ,
                                          ),
                                          SizedBox(width: 5,),
                                          Text('₱ 74.53'),
                                        
                                        ],
                                      ),
                                    
                                    ),
                                    ),
                                      Spacer(),
                                        Icon(Icons.more_horiz_sharp,size: 15,)
                                  ],
                                ),
                               
                            
                              ),
                              SizedBox(height: 20,),
                               SizedBox(
                            height: 56,
                            width: 324,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Color(0xFF1BAE76),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    10,
                                  ),
                                ),
                              ),
                              
                             child : Text(
                                'Place Order',
                                style: TextStyle(fontWeight: .w600, color: Colors.white, fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 150),
              ],
            ),
            Positioned( top: 250,
              child: Container(height: 156, width: 344,padding:.only(top: 20,left: 20,right: 20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
               Text('Delivery Address', style: TextStyle(fontSize: 16, fontWeight: .w600),),
               SizedBox(height: 15,),
                Text('2nd Door Emi', style: TextStyle(fontSize: 14, fontWeight: .w600),),
                SizedBox(height: 10,),
                 Text('Carnation St., Sunflower Village, Brgy. Garden', style: TextStyle(fontSize: 12, fontWeight: .w400, color: Color(0xFF808080) ),),
                 SizedBox(height: 10,),
                 Row(
                   children: [
                     OutlinedButton(onPressed: (){}, child: Row(children: [Image(image: AssetImage('assets/images/Edit Square.png')),
                     Text('Edit Address',style: TextStyle(fontSize: 12),)
                     ],)),
                     SizedBox(width: 5,),
                     OutlinedButton(onPressed: (){}, child: Row(children: [Image(image: AssetImage('assets/images/note.png')),
                 Text('Add Note',style: TextStyle(fontSize: 12),)
                 ],))
                   ],
                 )
              ],),),
            ),

            
          ],
        ),
      ),
    );
  }
}

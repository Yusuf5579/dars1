import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffee.dart';
import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffeemenu2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Coffeemenu extends StatelessWidget {
  const Coffeemenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(255, 211, 210, 210),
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
                                        icon: Icon(Icons.person_outline_rounded),
                                        color: Colors.white,
                                        iconSize: 32,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 30),
                              Padding(
                                padding: .symmetric(horizontal: 10),
                                child: SizedBox(
                                  height: 40,
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.circular(
                                          10,
                                        ),
                                      ),
                                    ),
                                    icon: Icon(
                                      Icons.search,
                                      color: Color(0xFF1BAE76),
                                      size: 24,
                                    ),
                                    label: Text(
                                      'Search Coffee',
                                      style: TextStyle(
                                        color: Color(0xFF989898),
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Column(
                  children: [
                    Padding(
                      padding: .only(top: 100,),
                      child: SingleChildScrollView( scrollDirection: .horizontal,
                        child: Row(
                          spacing: 10,
                          children: [
                            SizedBox(width: 10,),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF1BAC75),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(10),
                                ),
                              ),
                              child: Text('Coppuccino'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => Coffeemenu2(),));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(10),
                                ),
                              ),
                              child: Text('Macchiato'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                              
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(10),
                                ),
                              ),
                              child: Text('Latte'),
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(10),
                                ),
                              ),
                              child: Text('Decef'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding:.only(top: 20, bottom: 20),
                      child: Wrap(
                        spacing: 20, runSpacing: 20,
                        children:[ Container(
                          height: 239,
                          width: 167,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Container(
                                  height: 132,
                                  width: 147,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/Frame.png',
                                      ),
                                      fit: .cover,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Align(
                                    alignment: .topLeft,
                                    child: Container(
                                      height: 30,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: .only(left: 5),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Color(0xFFFBBE21),
                                              size: 18,
                                            ),
                                            Text(
                                              '4.8',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: .w600,
                                                fontSize: 13,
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
                                padding: .only(left: 20),
                                child: Text(
                                  'Cappuccino',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: .w600,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20),
                                child: Text(
                                  'Classic',
                                  style: TextStyle(
                                    fontSize: 12,
                                    
                                    color: Color(0xFF9B9B9B),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20, right: 10),
                                child: Row(
                                 mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text('₱ 45.13', style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: .w500),),
                                SizedBox(height: 30, width: 30,
                                  child: IconButton(onPressed: (){},
                                  style: IconButton.styleFrom(
                                    
                                    backgroundColor: Color(0xFF1CAD76),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                                  ),
                                   icon: Icon(Icons.add, size: 14, color: Colors.white,)),
                                )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                       Container(
                          height: 239,
                          width: 167,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Container(
                                  height: 132,
                                  width: 147,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/love.png',
                                      ),
                                      fit: .cover,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Align(
                                    alignment: .topLeft,
                                    child: Container(
                                      height: 30,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: .only(left: 5),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Color(0xFFFBBE21),
                                              size: 18,
                                            ),
                                            Text(
                                              '5.0',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: .w600,
                                                fontSize: 13,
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
                                padding: .only(left: 20),
                                child: Text(
                                  'Cappuccino',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: .w600,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20),
                                child: Text(
                                  'Chiaro',
                                  style: TextStyle(
                                    fontSize: 12,
                                    
                                    color: Color(0xFF9B9B9B),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20, right: 10),
                                child: Row(
                                 mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text('₱ 64.53', style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: .w500),),
                                SizedBox(height: 30, width: 30,
                                  child: IconButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => Coffee(),));
                                  },
                                  style: IconButton.styleFrom(
                                    
                                    backgroundColor: Color(0xFF1CAD76),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                                  ),
                                   icon: Icon(Icons.add, size: 14, color: Colors.white,)),
                                )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                     Container(
                          height: 239,
                          width: 167,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Container(
                                  height: 132,
                                  width: 147,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/Flame.png',
                                      ),
                                      fit: .cover,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Align(
                                    alignment: .topLeft,
                                    child: Container(
                                      height: 30,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: .only(left: 5),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Color(0xFFFBBE21),
                                              size: 18,
                                            ),
                                            Text(
                                              '4.8',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: .w600,
                                                fontSize: 13,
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
                                padding: .only(left: 20),
                                child: Text(
                                  'Cappuccino',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: .w600,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20),
                                child: Text(
                                  'Scuro',
                                  style: TextStyle(
                                    fontSize: 12,
                                    
                                    color: Color(0xFF9B9B9B),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20, right: 10),
                                child: Row(
                                 mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text('₱ 75.50', style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: .w500),),
                                SizedBox(height: 30, width: 30,
                                  child: IconButton(onPressed: (){},
                                  style: IconButton.styleFrom(
                                    
                                    backgroundColor: Color(0xFF1CAD76),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                                  ),
                                   icon: Icon(Icons.add, size: 14, color: Colors.white,)),
                                )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                            Container(
                          height: 239,
                          width: 167,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Container(
                                  height: 132,
                                  width: 147,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/Fhame.png',
                                      ),
                                      fit: .cover,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Align(
                                    alignment: .topLeft,
                                    child: Container(
                                      height: 30,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: .only(left: 5),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Color(0xFFFBBE21),
                                              size: 18,
                                            ),
                                            Text(
                                              '5.0',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: .w600,
                                                fontSize: 13,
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
                                padding: .only(left: 20),
                                child: Text(
                                  'Cappuccino',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: .w600,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20),
                                child: Text(
                                  'with Chocolate',
                                  style: TextStyle(
                                    fontSize: 12,
                                    
                                    color: Color(0xFF9B9B9B),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: .only(left: 20, right: 10),
                                child: Row(
                                 mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text('₱ 75.50', style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: .w500),),
                                SizedBox(height: 30, width: 30,
                                  child: IconButton(onPressed: (){},
                                  style: IconButton.styleFrom(
                                    
                                    backgroundColor: Color(0xFF1CAD76),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
                                  ),
                                   icon: Icon(Icons.add, size: 14, color: Colors.white,)),
                                )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        ]
                      ),
                    ),
                  ],
                ),
              ],
            ),
           Positioned(top: 190,right: 5, child:  Image(image: AssetImage('assets/images/Banner.png')))
          ],
        ),
      ),
    );
  }
}

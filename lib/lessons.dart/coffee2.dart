import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Coffee2 extends StatefulWidget {
  const Coffee2({super.key});

  @override
  State<Coffee2> createState() => _Coffee2State();
}

class _Coffee2State extends State<Coffee2> {
  @override
   String soz ='X';
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 211, 210, 210),
      body: Center(child: Row(
        crossAxisAlignment: .center,
        spacing: 20,
        children: [
        InkWell(onTap:() {
          if (Text==soz) {
          setState(() { 
            
          });
          } else{ Text ==soz;}
        }, child:  Container(height: 100, width: 100, color: Colors.white,
        alignment: .center,
        child: Text( soz,style: TextStyle(color: Colors.black),),
        )),
               InkWell(onTap:() {
          setState(() {  
          
          });
        }, child:  Container(height: 100, width: 100, color: Colors.white,
        alignment: .center,
        child: Text('X',style: TextStyle(color: Colors.black),),
        )),
            InkWell(onTap:() {
          setState(() { 
          
          });
        }, child:  Container(height: 100, width: 100, color: Colors.white,
        alignment: .center,
        child: Text("X",style: TextStyle(color: Colors.black),),
        )),
      ],),)
    );
  }
}

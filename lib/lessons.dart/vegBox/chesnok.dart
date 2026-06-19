import 'package:dars1/provider/vegBox_provider.dart';
import 'package:dars1/lessons.dart/vegBox/ovqat.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Chesnok extends StatefulWidget {
  const Chesnok({super.key});

  @override
  State<Chesnok> createState() => _ChesnokState();
}

class _ChesnokState extends State<Chesnok> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell( onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return ChangeNotifierProvider(create:(context) => VegboxProvider(), child: Ovqat(),);
        },));
      },
        child: Container(height: .infinity, width: .infinity, decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/chesnok.png'), fit: .cover)),
        child: Center(child: Padding(
          padding: .only(left: 24),
          child: Row( spacing: 14,
            children: [
              Image(image: AssetImage('assets/images/torburche.png')),
              Text('VegBox', style: TextStyle(fontSize: 40, fontWeight: .bold, color: Color(0xFF61AD4E)),)
            ],
          ),
        )),
        ),
      ),
    );
  }
}
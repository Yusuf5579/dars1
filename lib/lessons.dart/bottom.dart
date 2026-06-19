import 'package:dars1/lessons.dart/bottom_body1.dart';
import 'package:flutter/material.dart';

class Bottom extends StatefulWidget {
  const Bottom({super.key});

  @override
  State<Bottom> createState() => _BottomState();
}

class _BottomState extends State<Bottom> {
  List<Map<String,dynamic>> items= [{
  'icon': Icons.home, 'label': 'home'
  },{
  'icon': Icons.person, 'label': 'person'
  },{
  'icon': Icons.settings, 'label': 'settings'
  },];
  int page =0;
  List<Widget> pages=[
    BottomBody1(),
    Container(child: Center(child: Text('person')),),
    Container(child: Center(child: Text('settings')),)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: pages[page],
     bottomNavigationBar: BottomNavigationBar(onTap: (value) {
       setState(() {
         page = value;
       });
     },
     currentIndex: page,
     selectedItemColor: Colors.red,
     unselectedItemColor: const Color.fromARGB(255, 174, 169, 169),
     items: List.generate(items.length,(index) {
       return BottomNavigationBarItem(icon: Icon(items[index]['icon']), label: items[index]['label']);
       
     }, 
     ),
     
     ),
    );
  }
}
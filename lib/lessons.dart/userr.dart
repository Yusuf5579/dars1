import 'package:dars1/provider/check_provider.dart';
import 'package:dars1/provider/switch_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Userr extends StatefulWidget {
  const Userr({super.key});

  @override
  State<Userr> createState() => _UserrState();
}

class _UserrState extends State<Userr> {
  String selectedColor = 'Blue';

  int count = 0;
  // bool agree = true;
  // bool agree2 = false;
  bool agree3 = false;
  bool isSwitch = true;
  bool isSwitch2 = false;
  bool isSwitch3 = true;
  bool isSwitch4 = true;
  double ovoz = 100;
  int son = 0;
  int son2 = 0;
  String? answ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back, size: 28),
        ),
        title: Text(
          'Interactive profile',
          style: TextStyle(
            color: const Color.fromARGB(255, 103, 103, 103),
            fontSize: 24,
            fontWeight: .w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.settings, size: 28)),
        ],
        actionsPadding: .only(right: 10),
      ),
      body: Container(
        height: .infinity,
        width: .infinity,
        color: const Color.fromARGB(255, 201, 200, 200),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 80,
                width: .infinity,
                margin: .symmetric(vertical: 20, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey, width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage('assets/images/sasuke.jpg'),
                      ),
                      SizedBox(width: 10),
                      Column(
                        children: [
                          Text(
                            "Sasuke Uchiha",
                            style: TextStyle(fontSize: 20, fontWeight: .w600),
                          ),
                          Container(
                            height: 27,
                            width: 145,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color.fromARGB(255, 165, 236, 173),
                            ),
                            alignment: .center,
                            child: Text(
                              "Status: Active",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 125,
                width: .infinity,
                margin: .symmetric(horizontal: 10),
                padding: .only(left: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey, width: 2),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.5,
                          child: CupertinoCheckbox(
                            value: context.watch<CheckProvider>().agree,
                           onChanged: (value){
            context.read<CheckProvider>().check1(value!);
          }
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          'Notifications',
                          style: TextStyle(fontSize: 18, fontWeight: .w600),
                        ),
                        Spacer(),
                        Transform.scale(
                          scale: 0.7,
                          child: CupertinoSwitch(
                            value: context.watch<SwitchProvider>().isSwitch,
                            onChanged: (value) {
                              context.read<SwitchProvider>().switch1(value);
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.5,
                          child: CupertinoCheckbox(
                            value:context.watch<CheckProvider>().agree2, 
                            onChanged: (value){
            context.read<CheckProvider>().check2(value!);
          })
                            
                        ),
                        SizedBox(width: 20),
                        Text(
                          'Email Updates',
                          style: TextStyle(fontSize: 18, fontWeight: .w600),
                        ),
                        Spacer(),
                        Transform.scale(
                          scale: 0.7,
                          child: CupertinoSwitch(
                            value: context.watch<SwitchProvider>().isSwitch2,
                            onChanged: (value) {
                              context.read<SwitchProvider>().switch2(value);
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 1.5,
                          child: CupertinoCheckbox(
                            value:context.watch<CheckProvider>().agree3, 
                            onChanged: (value){
            context.read<CheckProvider>().check3(value!);
          }
                          ),
                        ),
                        SizedBox(width: 20),
                        Text(
                          'Dark Mode',
                          style: TextStyle(fontSize: 18, fontWeight: .w600),
                        ),
                        Spacer(),
                        Transform.scale(
                          scale: 0.7,
                          child: CupertinoSwitch(
                            value: context.watch<SwitchProvider>().isSwitch3,
                            onChanged: (value) {
                             context.read<SwitchProvider>().switch3(value);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: .symmetric(vertical: 20),
                child: Container(
                  height: 50,
                  width: .infinity,
                  margin: .symmetric(horizontal: 10),
                  padding: .only(left: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey, width: 2),
                  ),
                  child: ListTile(
                    contentPadding: .zero,
                   onTap: () {
                      context.read<SwitchProvider>().switch4(!context.read<SwitchProvider>().isSwitch4);
                   },
                    title: Text(
                      'Privacy Mode',
                      style: TextStyle(fontSize: 18, fontWeight: .w600),
                    ),
                    trailing: Transform.scale(
                      scale: 0.7,
                      child: CupertinoSwitch(
                        value: context.watch<SwitchProvider>().isSwitch4,
                        onChanged: (value) {
                          context.read<SwitchProvider>().switch4(value);
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: 80,
                width: .infinity,
                margin: .symmetric(horizontal: 10),
                padding: .only(left: 10, top: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey, width: 2),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Gender:',
                          style: TextStyle(fontSize: 18, fontWeight: .w600),
                        ),
                        SizedBox(width: 50),
                        RadioGroup(
                          onChanged: (value) {
                           context.read<CheckProvider>().radio(value!);
                          },

                          groupValue: context.watch<CheckProvider>().answ,

                          child: Row(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Male',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: .w600,
                                    ),
                                  ),
                                  Radio(
                                    value: 'Male',
                                    activeColor: Colors.blue,
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Row(
                                children: [
                                  Text(
                                    'Female',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: .w600,
                                    ),
                                  ),
                                  Radio(
                                    value: 'Female',
                                    activeColor: Colors.blue,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          'Theme Color:',
                          style: TextStyle(fontSize: 18, fontWeight: .w600),
                        ),
                        SizedBox(width: 10),
                        SizedBox(
                          height: 25,
                          width: 130,

                          child: Container(
                            height: 40,
                            width: .minPositive,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Colors.black),
                                top: BorderSide(color: Colors.black),
                                left: BorderSide(color: Colors.black),
                                right: BorderSide(color: Colors.black),
                              ),
                              borderRadius: BorderRadius.circular(20)
                            ),
                            child: DropdownButton(
                              value: context.watch<CheckProvider>().selectedColor, 
                              hint: Text('blue',  style: TextStyle(color: Colors.blue),),
                             padding: .only(left: 20),
                            
                              items: [
                                DropdownMenuItem(
                                  value: 'red',
                                  child: Text(
                                    'red',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                                DropdownMenuItem(
                                  value: 'Blue',
                                  child: Text(
                                    'blue',
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                ),
                                DropdownMenuItem(
                                  value: 'yellow',
                                  child: Text(
                                    'yellow',
                                    style: TextStyle(color: Colors.yellow),
                                  ),
                                ),
                                DropdownMenuItem(
                                  value: 'green',
                                  child: Text(
                                    'green',
                                    style: TextStyle(color: Colors.green),
                                  ),
                                ),
                              ],
                              onChanged: (value) {
                                context.read<CheckProvider>().selected(value!);
                              },
                            ),
                          ),
                          
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: .symmetric(vertical: 20),
                child: Container(
                  height: 100,
                  width: .infinity,
                  margin: .symmetric(horizontal: 10),
                  padding: .only(left: 10, top: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey, width: 2),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.favorite, color: Colors.red),
                          SizedBox(width: 20),
                          Text(
                            'Likes:',
                            style: TextStyle(fontSize: 18, fontWeight: .w600),
                          ),
                          SizedBox(width: 20),
                          Text(
                            context.watch<CheckProvider>().son.toString(),
                            style: TextStyle(fontSize: 18, fontWeight: .w600),
                          ),
                          SizedBox(width: 20),
                          CupertinoSlider(
                            value: context.watch<CheckProvider>().ovoz,
                            onChanged: (value) {
                              context.read<CheckProvider>().sound(value);
                            },
                            activeColor: Colors.blue,
                            max: 100,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(
                            height: 30,
                            width: 120,
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<CheckProvider>().like();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    10,
                                  ),
                                ),
                              ),

                              child: Row(
                                children: [
                                  Icon(Icons.favorite_sharp),
                                  SizedBox(width: 15),
                                  Text(
                                    'Like',
                                    style: TextStyle(fontWeight: .w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          SizedBox(
                            height: 30,
                            width: 120,
                            child: ElevatedButton(
                              onPressed: () {
                                                              context.read<CheckProvider>().remove();

                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  201,
                                  200,
                                  200,
                                ),
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    10,
                                  ),
                                ),
                              ),

                              child: Row(
                                children: [
                                  Icon(Icons.restart_alt_rounded, size: 21),
                                  SizedBox(width: 15),
                                  Text(
                                    'Reset',
                                    style: TextStyle(fontWeight: .w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Container(
                height: 50,
                width: .infinity,
                margin: .symmetric(horizontal: 10),
                padding: .only(left: 10, top: 0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey, width: 2),
                ),
                child: Row(
                  spacing: 5,
                  crossAxisAlignment: .center,
                  children: [
                    Text('Quantity:', style: TextStyle(fontWeight: .w600)),
                    SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        context.read<CheckProvider>().minus();
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        color: Colors.blue,
                        alignment: .topCenter,
                        child: Icon(
                          Icons.minimize_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      height: 30,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      alignment: .center,
                      child: Text(context.watch<CheckProvider>().son2.toString()),
                    ),
                    InkWell(
                      onTap: () {
                        context.read<CheckProvider>().plus();
                        
                      },

                      child: Container(
                        height: 40,
                        width: 40,
                        color: const Color.fromARGB(255, 103, 103, 103),
                        alignment: .center,
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 70,
                width: .infinity,
                margin: .symmetric(horizontal: 10),
                padding: .all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey, width: 2),
                ),
                child: SizedBox(
                  height: .infinity,
                  width: .infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      'Save Changes',
                      style: TextStyle(fontWeight: .w600),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

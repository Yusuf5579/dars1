import 'package:flutter/material.dart';

class Dialog extends StatefulWidget {
  const Dialog({super.key});

  @override
  State<Dialog> createState() => _DialogState();
}

class _DialogState extends State<Dialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 10,
          children: [
            ElevatedButton(onPressed: (){
             showDialog(context: context,
             barrierDismissible: false,
             barrierColor: Colors.red,
              builder: (context) {
                return AlertDialog(

                );
              },
              );
            }, 
            child: Text('dialog'))
          ],
        ),
      ),
    );
  }
}
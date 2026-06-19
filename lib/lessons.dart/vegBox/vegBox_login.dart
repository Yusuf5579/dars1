import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class VegboxLogin extends StatefulWidget {
  const VegboxLogin({super.key});

  @override
  State<VegboxLogin> createState() => _VegboxLoginState();
}

class _VegboxLoginState extends State<VegboxLogin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // color: Colors.deepOrange,
          image: DecorationImage(
            image: AssetImage('assets/images/vegetable.png'),
            // fit: .cover,
          ),
        ),
      ),
    );
  }
}

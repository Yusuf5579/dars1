import 'package:dars1/provider/vegBox_provider.dart';
import 'package:dars1/lessons.dart/vegBox/vegBox_login.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Ovqat extends StatefulWidget {
  const Ovqat({super.key});

  @override
  State<Ovqat> createState() => _OvqatState();
}

class _OvqatState extends State<Ovqat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Consumer<VegboxProvider>(
            builder: (context, provider, child) {
              return PageView.builder(
                itemCount: provider.images.length,
                controller: context.watch<VegboxProvider>().pageController,
                onPageChanged: (value) {
                  value = context.watch<VegboxProvider>().page;
                },
                itemBuilder: (context, index) {
                  return Image(
                    image: AssetImage(provider.images[index]),
                    fit: .cover,
                  );
                },
              );
            },
          ),
          Padding(
            padding: .symmetric(horizontal: 16, vertical: 40),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Container(
                  height: 4,
                  width: 110,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  height: 4,
                  width: 110,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  height: 4,
                  width: 110,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            top: 403,
            child: SizedBox(
              height: 46,
              width: 46,
              child: ElevatedButton(
                onPressed: () {
                  context.read<VegboxProvider>().minus();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: .zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                ),
                child: Icon(
                  Icons.arrow_back,
                  size: 25,
                  color: Color(0xFF61AD4E),
                ),
              ),
            ),
          ),
          Positioned(
            right: 24,
            top: 403,
            child: SizedBox(
              height: 46,
              width: 46,
              child: ElevatedButton(
                onPressed: () {
                  context.read<VegboxProvider>().plus();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: .zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                ),
                child: Icon(
                  Icons.arrow_forward,
                  size: 25,
                  color: Color(0xFF61AD4E),
                ),
              ),
            ),
          ),
          Positioned(
            top: 570,
            left: 20,
            child: Container(
              height: 229,
              width: 352,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              padding: .all(20),
              child: Column(
                crossAxisAlignment: .start,
                spacing: 12,
                children: [
                  Text(
                    'Welcome to VegBox',
                    style: TextStyle(fontSize: 16, color: Color(0xFF97999D)),
                  ),
                  Text(
                    'Effortless access for your daily needs.',
                    style: TextStyle(fontSize: 24, color: Color(0xFF1C2229)),
                  ),
                  SizedBox(
                    height: 46,
                    width: 305,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) {
                          return ChangeNotifierProvider( create: (context) => VegboxProvider(), child: VegboxLogin(),);
                        },));
                      },
                      style: ElevatedButton.styleFrom(
                        alignment: .center,
                        padding: .only(left: 100),
                        backgroundColor: Color(0xFF61AD4E),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(15),
                        ),
                      ),
                      child: Row(
                        children: [
                          Text('Get started', style: TextStyle(fontSize: 16)),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text: '                       Already have account?',
                      style: TextStyle(fontSize: 12, color: Color(0xFF97999D)),
                      children: [
                        TextSpan(
                          text: 'Login here',
                          style: TextStyle(color: Color(0xFF61AD4E)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

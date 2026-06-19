import 'package:dars1/lessons.dart/Account.dart/google2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Google extends StatefulWidget {
  const Google({super.key});

  @override
  State<Google> createState() => _GoogleState();
}

final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
final formKey = GlobalKey<FormState>();
final formKey2 = GlobalKey<FormState>();
bool koz = true;
bool korin = true;
class _GoogleState extends State<Google> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          children: [
            Container(
              height: 850,
              width: 360,

              margin: .only(left: 25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: .only(top: 0),
                    child: SizedBox(
                      width: 350,
                      height: 55,
                      child: Row(
                        spacing: 2,
                        children: [
                          Padding(
                            padding: .only(left: 20),
                            child: Text(
                              '9:41',
                              style: TextStyle(fontWeight: .bold),
                            ),
                          ),
                          Padding(
                            padding: .only(left: 220),
                            child: Icon(
                              Icons.signal_cellular_alt_rounded,
                              size: 18,
                            ),
                          ),
                          Icon(CupertinoIcons.wifi, size: 18),
                          Icon(CupertinoIcons.battery_100, size: 18),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    spacing: 5,
                    children: [
                      Padding(
                        padding: .only(left: 20),
                        child: Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            image: DecorationImage(
                              image: AssetImage('assets/images/logo.png'),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'Logoipsum',
                        style: TextStyle(fontWeight: .bold, fontSize: 18),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .only(left: 20, top: 30),
                    child: Text(
                      "Sign in to your account",
                      style: TextStyle(fontSize: 36, fontWeight: .bold),
                    ),
                  ),
                  Padding(
                    padding: .only(left: 20, top: 5),
                    child: Text(
                      "Enter your email and password to log in",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: .bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Padding(
                    padding: .only(left: 20, top: 30),
                    child: Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: .bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Padding(
                    padding: .symmetric(horizontal: 20),
                    child:  Form(
                      key: formKey,
                      child: TextFormField(
                          controller: emailController,
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "to'ldiring";
                            } else {
                              return null;
                            }
                          },
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 224, 221, 221),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blue),
                          ),
                          hintText: 'Email',
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: .only(left: 20, top: 15),
                    child: Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: .bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Padding(
                    padding: .symmetric(horizontal: 20),
                    child: Form(
                       key: formKey2,
                      child: TextFormField(
                        controller: passwordController,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return "to'ldiring";
                          } else {
                            return null;
                          }
                        },
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 216, 215, 215),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blue),
                          ),
                          hintText: 'password',
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                koz=!koz;
                                korin = !korin;
                              });
                            },

                            icon: koz ? Icon(Icons.remove_red_eye_outlined): Icon(CupertinoIcons.eye_slash),
                          ),
                        ),
                        obscureText: korin,
                      ),
                    ),
                  ),

                  Padding(
                    padding: .only(left: 215, top: 15, bottom: 20),
                    child: InkWell(
                      onTap: () {
                        print('Forgot password');
                      },
                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(color: Colors.blue, fontWeight: .bold),
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: .only(bottom: 30),
                      child: SizedBox(
                        height: 50,
                        width: 310,
                        child: ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState?.validate() ?? false) {
                              print(emailController.text);
                            }
                             if (formKey2.currentState?.validate() ?? false) {
                              print(passwordController.text);
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              54,
                              41,
                              233,
                            ),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          child: Text('Log in'),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    spacing: 10,
                    children: [
                      Padding(
                        padding: .only(left: 20),
                        child: Container(
                          width: 135,
                          height: 1,
                          color: const Color.fromARGB(255, 213, 214, 214),
                        ),
                      ),
                      Text(
                        'Or',
                        style: TextStyle(color: Colors.grey, fontWeight: .bold),
                      ),
                      Container(
                        width: 135,
                        height: 1,
                        color: const Color.fromARGB(255, 214, 213, 213),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .only(top: 20, left: 20),
                    child: SizedBox(
                      height: 50,
                      width: 310,
                      child: OutlinedButton(
                        onPressed: () {
                          print('Google');
                        },
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                        ),
                        child: Row(
                          spacing: 8,
                          mainAxisAlignment: .center,
                          children: [
                            Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                color: Colors.amberAccent,
                                image: DecorationImage(
                                  image: AssetImage('assets/images/google.png'),
                                  fit: .cover,
                                ),
                              ),
                            ),
                            Text('Continue with Google'),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: .only(top: 10, left: 20),
                    child: SizedBox(
                      height: 50,
                      width: 310,
                      child: OutlinedButton(
                        onPressed: () {
                          print('Facebook');
                        },
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(10),
                          ),
                        ),
                        child: Row(
                          spacing: 8,
                          mainAxisAlignment: .center,
                          children: [
                            Container(
                              height: 22,
                              width: 22,
                              decoration: BoxDecoration(
                                color: Colors.amberAccent,
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/images/facebook.png',
                                  ),
                                  fit: .cover,
                                ),
                              ),
                            ),
                            Text('Continue with Facebook'),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: .only(top: 30, left: 60),
                        child: Text(
                          "Don't have an account?",
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Google2(),));
                        },
                        child: Padding(
                          padding: .only(top: 30, left: 5),
                          child: Text(
                            'Sign in',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ),
                    ],
                  ),
                 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

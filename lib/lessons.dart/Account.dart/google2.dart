import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Google2 extends StatefulWidget {
  const Google2({super.key});

  @override
  State<Google2> createState() => _Google2State();
}

final TextEditingController emailController2 = TextEditingController();
final TextEditingController passwordController2 = TextEditingController();
final formKey = GlobalKey<FormState>();
final formKey2 = GlobalKey<FormState>();
bool koz = true;
bool korin = true;
bool agree = true;
class _Google2State extends State<Google2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 850,
        width: .infinity,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 32, 243, 250),
              const Color.fromARGB(255, 30, 145, 239),
            ],
            transform: GradientRotation(250),
          ),

          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            SizedBox(
              width: 350,
              height: 55,
              child: Row(
                spacing: 2,
                children: [
                  Padding(
                    padding: .only(left: 20),
                    child: Text('9:41', style: TextStyle(fontWeight: .bold)),
                  ),
                  Padding(
                    padding: .only(left: 220),
                    child: Icon(Icons.signal_cellular_alt_rounded, size: 18),
                  ),
                  Icon(CupertinoIcons.wifi, size: 18),
                  Icon(CupertinoIcons.battery_100, size: 18),
                ],
              ),
            ),
            Row(
              spacing: 5,
              mainAxisAlignment: .center,
              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    image: DecorationImage(
                      image: AssetImage('assets/images/logo.png'),
                    ),
                  ),
                ),

                Text(
                  'Logoipsum',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Container(
              height: 590,
              width: 310,
              margin: .only(top: 30),
              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: .only(top: 25, bottom: 10),
                    child: Text(
                      'Login',
                      style: TextStyle(fontSize: 38, fontWeight: .bold),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Padding(
                        padding: .only(left: 0),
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
                         Navigator.pop(context);
                        },
                        child: Padding(
                          padding: .only(top: 0, left: 5),
                          child: Text(
                            'Sign in',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: .start,
                    children: [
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
                        child: Form(
                          key: formKey,
                          child: TextFormField(
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return "to'ldiring";
                              } else {
                                null;
                              }
                            },
                            controller: emailController2,
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide: BorderSide(
                                  color: const Color.fromARGB(
                                    255,
                                    224,
                                    221,
                                    221,
                                  ),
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
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return "to'ldiring";
                              } else {
                                return null;
                              }
                            },
                            controller: passwordController2,
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                                borderSide: BorderSide(
                                  color: const Color.fromARGB(
                                    255,
                                    224,
                                    221,
                                    221,
                                  ),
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
                                    koz = !koz;
                                    korin = !korin;
                                  });
                                },
                                icon: koz
                                    ? Icon(Icons.remove_red_eye_outlined)
                                    : Icon(CupertinoIcons.eye_slash),
                              ),
                            ),
                            obscureText: korin,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .symmetric(vertical: 5,),
                    child: Row(
                      children: [
                        Padding(
                          padding: .only(left: 10),
                          child:  Transform.scale(
                            scale: 1,
                            child: Checkbox(
                              value: agree,
                              onChanged: (value) {
                                setState(() {
                                  agree = value!;
                                });
                              },
                              activeColor: Colors.blue,
                            ),
                          ),
                        ),
                    
                        Text('Remember me', style: TextStyle(fontWeight: .bold)),
                        Padding(
                          padding: .only(left: 30),
                          child: InkWell(
                            onTap: () {
                              print('Forgot password');
                            },
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: .bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 50,
                    width: 270,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (formKey.currentState?.validate() ?? false) {
                            print(emailController2.text);}
                            if (formKey2.currentState?.validate() ?? false) {
                              print(passwordController2.text);
                            
                          }
                        });
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 54, 41, 233),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: Text('Log in'),
                    ),
                  ),
                  Row(
                    spacing: 5,
                    children: [
                      Padding(
                        padding: .only(left: 20),
                        child: Container(
                          width: 120,
                          height: 1,
                          color: const Color.fromARGB(255, 214, 213, 213),
                        ),
                      ),
                      Text(
                        'Or',
                        style: TextStyle(color: Colors.grey, fontWeight: .bold),
                      ),
                      Container(
                        width: 125,
                        height: 1,
                        color: const Color.fromARGB(255, 214, 213, 213),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .only(left: 20, top: 15),
                    child: SizedBox(
                      height: 50,
                      width: 270,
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
                      width: 270,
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

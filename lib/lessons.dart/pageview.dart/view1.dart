import 'package:dars1/lessons.dart/Account.dart/coffeeapp.dart/coffee.dart';
import 'package:dars1/lessons.dart/pageview.dart/vendors.dart';
import 'package:flutter/material.dart';

class View1 extends StatefulWidget {
  const View1({super.key});

  @override
  State<View1> createState() => _View1State();
}

class _View1State extends State<View1> {
  final PageController pageController = PageController();
  
  List<Tools> tools = [
    Tools(image: 'assets/images/kampr.png', title: 'Now reading books will be easier', subtitle: ' Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.'),
  Tools(image:  'assets/images/qora.png', title:'Your Bookish Soulmate Awaits', subtitle: 'Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.'),
  Tools(image: 'assets/images/oq.png', title: 'Start Your Adventure', subtitle:  'Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let\'s go!')
  ];
  int page = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(automaticallyImplyLeading: false,),
      body: Padding(
        padding: .only(top: 50, left: 20, right: 20),
        child: Column(
          spacing: 20,
          crossAxisAlignment: .start,
          children: [
            Text(
              "Skip",
              style: TextStyle(color: Colors.purple, fontWeight: .bold),
            ),
            SizedBox(
              height: 500,
              width: .infinity,
              child: PageView.builder(
                itemCount: tools.length,
                controller: pageController,
                physics: BouncingScrollPhysics(),
                onPageChanged: (v) {
                  setState(() {
                    page = v;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        height: 320,
                        width: .infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(tools[index].image),
                            fit: .cover,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 80,
                        width: 280,

                        child: Text(
                          tools[index].title,
                          style: TextStyle(fontSize: 28, fontWeight: .bold),
                          textAlign: .center,
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 80,
                        width: 290,
                        child: Text(
                          tools[index].subtitle,
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                          textAlign: .center,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: .center,
                  spacing: 5,
                  children: [
                    ...List.generate(tools.length, (index) {
                      return CircleAvatar(
                        radius: page == index ? 4 : 2,
                        backgroundColor: page == index
                            ? Colors.purple
                            : Colors.grey,
                      );
                    }),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  width: .infinity,
                  child: ElevatedButton(
                    onPressed: () {
                     pageController.nextPage(duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
                    if (page == tools.length-1) {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Vendors(),));
                    }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 119, 32, 134),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Get Started'),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  width: .infinity,
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    child: Text(
                      'Sign In',
                      style: TextStyle(fontWeight: .bold, color: Colors.purple),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Tools {
  String image ;
  String title;
  String subtitle;
 
 Tools ({
  required this.image,
  required this.title,
  required this.subtitle
 });
}
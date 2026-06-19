import 'package:flutter/material.dart';

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  final PageController pageController = PageController();
  int page = 0;
  final List<Color> pages = [
    Colors.red,
    Colors.yellow,
    Colors.green,
    Colors.purple,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(page.toString())),
      body: Column(
        children: [
          SizedBox(height: 200),
          Expanded(
            child: Stack(
              children: [
                PageView.builder(
                  controller: pageController,
                  physics: BouncingScrollPhysics(),
                  onPageChanged: (v) {
                    setState(() {
                      page = v;
                    });
                  },
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    return Container(width: 402, color: pages[index]);
                  },
                ),
                Positioned(
                  top: 20,
                  right: 20,
                  child: Container(
                    padding: .symmetric(vertical: 2, horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black.withValues(alpha: .5),
                    ),
                    child: Text(
                      '${page + 1}/${pages.length}',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: .center,
                  spacing: 5,
                  children: [
                    Text('data'),
                    ...List.generate(pages.length, (index) {
                      return CircleAvatar(
                        radius: page == index ? 8 : 4,
                        backgroundColor: page == index
                            ? Colors.red
                            : Colors.white,
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: .only(left: 38),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            FloatingActionButton(
              onPressed: () {
                if (page != 0) {
                  pageController.previousPage(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeOutQuart,
                  );
                }
              },
              child: Icon(Icons.arrow_left),
            ),
            FloatingActionButton(
              onPressed: () {
                if (page != pages.length -1 ) {
                  pageController.nextPage(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Icon(Icons.arrow_right),
            ),
          ],
        ),
      ),
    );
  }
}

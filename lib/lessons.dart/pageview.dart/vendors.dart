import 'package:flutter/material.dart';

class Vendors extends StatefulWidget {
  const Vendors({super.key});

  @override
  State<Vendors> createState() => _VendorsState();
}

class _VendorsState extends State<Vendors> with SingleTickerProviderStateMixin {
  late final TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 5, vsync: this);
  }

  List<Map<String, dynamic>> books = [
    {'image': 'assets/images/gq.png', 'title': 'Wattpad', 'stars': 5},
    {'image': 'assets/images/gw.png', 'title': 'Kuromi','stars': 5},
    {'image': 'assets/images/ge.png', 'title': 'Crane & Co','stars': 5},
    {'image': 'assets/images/gr.png', 'title': 'GooDay','stars': 5},
    {'image': 'assets/images/gt.png', 'title': 'HereHouse','stars': 5},
    {'image': 'assets/images/gy.png', 'title': 'Pappa Pig','stars': 5},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text(
          'Vendors',
          style: TextStyle(fontSize: 18, fontWeight: .bold),
        ),
        centerTitle: true,
        actions: [Icon(Icons.search)],
        actionsPadding: .only(right: 20),
      ),
      body: Padding(
        padding: .symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 20,
          children: [
            Column(
              children: [
                Text('Our Vendors', style: TextStyle(color: Colors.grey)),
                Text(
                  'Vendors',
                  style: TextStyle(color: Colors.purple, fontWeight: .bold),
                ),
              ],
            ),
            TabBar(
              isScrollable: true,
              dividerColor: Colors.white,
              physics: ClampingScrollPhysics(),
              controller: tabController,
              tabs: [
                Text('All'),
                Text('Books'),
                Text('Poems'),
                Text('Special for you'),
                Text('Status'),
              ],
            ),

            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 153,
                        width: 101,
                        color: Colors.white,
                        child: Column(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: Container(
                                height: 101,
                                width: 101,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(books[index]['image']),
                                  ),
                                ),
                              ),
                            ),
                            Text(books[index]["title"]),

                            Row(
                              children: List.generate(books[index]['stars'], (context) {
                                
                                return Icon(Icons.star,size: 18,color: Colors.amber,);
                              
                              }),

                            ),
                          
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 153,
                        width: 101,
                        color: Colors.white,
                        child: Column(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: Container(
                                height: 101,
                                width: 101,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(books[index]['image']),
                                  ),
                                ),
                              ),
                            ),
                            Text(books[index]["title"]),
                             Row(
                              children: List.generate(books[index]['stars'], (context) {
                                return Icon(Icons.star,size: 18,color: Colors.amber,);
                           
                              }),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 153,
                        width: 101,
                        color: Colors.white,
                        child: Column(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: Container(
                                height: 101,
                                width: 101,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(books[index]['image']),
                                  ),
                                ),
                              ),
                            ),
                            Text(books[index]["title"]),
                             Row(
                              children: List.generate(books[index]['stars'], (context) {
                                return Icon(Icons.star,size: 18,color: Colors.amber,);
                           
                              }),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 153,
                        width: 101,
                        color: Colors.white,
                        child: Column(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: Container(
                                height: 101,
                                width: 101,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(books[index]['image']),
                                  ),
                                ),
                              ),
                            ),
                            Text(books[index]["title"]),
                             Row(
                              children: List.generate(books[index]['stars'], (context) {
                                return Icon(Icons.star,size: 18,color: Colors.amber,);
                           
                              }),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 153,
                        width: 101,
                        color: Colors.white,
                        child: Column(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: Container(
                                height: 101,
                                width: 101,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(books[index]['image']),
                                  ),
                                ),
                              ),
                            ),
                            Text(books[index]["title"]),
                             Row(
                              children: List.generate(books[index]['stars'], (context) {
                                return Icon(Icons.star,size: 18,color: Colors.amber,);
                           
                              }),
                            ),
                          ],
                        ),
                      );
                    },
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

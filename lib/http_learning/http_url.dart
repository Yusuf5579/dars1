
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HttpUrl extends StatefulWidget {
  const HttpUrl({super.key});

  @override
  State<HttpUrl> createState() => _HttpUrlState();
}

class _HttpUrlState extends State<HttpUrl> {
  Future<List> getPosts() async {
    final http.Response response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),

      headers: {'Accept': 'application/json'},
    );
    final data = jsonDecode(response.body);

    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),

      body: FutureBuilder(
        future: getPosts(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,

              itemBuilder: (context, index) {
                final post = snapshot.data![index];

                return ListTile(
                  onTap: () => print(post),
                  
                  title: Text(post['title']),
                  subtitle: Text(post['body']),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString() 
            ));
          }

          return SizedBox();
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await getPosts();

          print(result);
        },
      ),
    );
  }
}

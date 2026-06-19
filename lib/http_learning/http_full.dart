// import 'dart:convert';

// import 'package:dars1/http_learning/http_again.dart';
import 'package:dars1/repositories/http_full_repository.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

class HttpFull extends StatefulWidget {
  const HttpFull({super.key});

  @override
  State<HttpFull> createState() => _HttpFullState();
}

class _HttpFullState extends State<HttpFull> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: HttpFullRepository().getPost(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return Center(child: Text('404', style: TextStyle(fontSize: 24)));
          } else if (snapshot.hasData) {
            // final malumot = snapshot.data!;
            return ListView.separated(
              itemCount: snapshot.data!.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                final item = snapshot.data![index];
                return ListTile(
                  leading: Row(
                    mainAxisSize: .min,
                    spacing: 5,
                    children: [
                      Text(item.id.toString()),
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(
                          item.image,
                        ),
                      ),
                    ],
                  ),
                  title: Text(item.name),
                  subtitle: Text('type: ${item.type}'),
                  trailing: Text('${item.price.toString()}\$'),
                );
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}

import 'dart:convert';
import 'package:dars1/repositories/http_exp_repository.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class HttpExp extends StatefulWidget {
  const HttpExp({super.key});

  @override
  State<HttpExp> createState() => _HttpExpState();
}

class _HttpExpState extends State<HttpExp> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: HttpExpRepository().getPost(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final post = snapshot.data![index];
                return ListTile(
                 
                  leading: Row( mainAxisSize: .min,
                    children: [
                      // Text(post.id.toString()),
                      CircleAvatar( radius: 20,
                        backgroundImage: NetworkImage( post.image),),
                    ],
                  ),
                  title: Text("name: ${post.name}",),
                  subtitle: Text("lastname: ${post.lastname}",),
                  trailing: Text("city: ${post.city}"),
                );
              },
            );
          } if (snapshot.hasError) {
            return Center(child: Text('404'),);

          } return SizedBox();
        },
      ),
    );
  }
}

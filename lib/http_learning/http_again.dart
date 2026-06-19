import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HttpAgain extends StatefulWidget {
  const HttpAgain({super.key});

  @override
  State<HttpAgain> createState() => _HttpAgainState();
}

class _HttpAgainState extends State<HttpAgain> {
  Future<List> getPost() async {
    final response = await http.get(
      Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/electronics'),
      headers: {'Accept': 'application/json'},
    );
    final List data = jsonDecode(response.body);
    for (var i = 0; i < data.length; i++) {
      malumot.add(
        Malumot(
          name: data[i]['name'],
          image: data[i]['image'],
          type: data[i]['type'],
          price: data[i]['price'],
          id: int.tryParse(data[i]['id'].toString()) ?? 0)
      );
    }
    return data;
  }

  final List<Malumot> malumot = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(future: getPost(), builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator.adaptive());
        } else if (snapshot.hasError) {
          return Center(child: Text('404', style: TextStyle(fontSize: 30),),);
        } else if (snapshot.hasData) {
        return ListView.builder(
          itemCount: malumot.length,
          itemBuilder: (context, index) {
          return ListTile(
            leading: Row(spacing: 5,
              mainAxisSize: .min,
            children: [
              Text(malumot[index].id.toString()),
              CircleAvatar(radius: 20, backgroundImage: NetworkImage(malumot[index].image),)
            ],
            ),
            title: Text(malumot[index].name),
            subtitle: Text('type: ${malumot[index].type}'),
            trailing: Text('${malumot[index].price.toString()}\$'),
          );
        },);
        }
        return SizedBox();
      }),
    );
  }
}

class Malumot {
  final String name;
  final String image;
  final String type;
  final int price;
  final int id;

  const Malumot({
    required this.name,
    required this.image,
    required this.type,
    required this.price,
    required this.id,
  });
}

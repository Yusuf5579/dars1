// import 'package:dars1/lessons.dart/field.dart';
import 'package:dars1/models/http_final_model.dart';
import 'package:dars1/repositories/http_final_repository.dart';
import 'package:flutter/material.dart';

class HttpScreen extends StatelessWidget {
final Item item;
const  HttpScreen({super.key, required this.item });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text(item.title), centerTitle: true,),
      body: FutureBuilder(
        future: HttpFinalRepository().getCoffee(item.id.toString()),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError) {
            return Center(child: Text('404'));
          }
          if (snapshot.hasData) {
            return Image(image: NetworkImage(snapshot.data!.image));
          }
          return SizedBox.shrink();
        },
      ),
   
    );
  }
}
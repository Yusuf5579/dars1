import 'package:dars1/repositories/http_final_repository.dart';
import 'package:flutter/material.dart';

class HttpFinal extends StatefulWidget {
  const HttpFinal({super.key});

  @override
  State<HttpFinal> createState() => _HttpFinalState();
}

class _HttpFinalState extends State<HttpFinal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: HttpFinalRepository().getCoffees(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError) {
            return Center(child: Text('404'));
          }
          if (snapshot.hasData) {
            return ListView.separated(
              itemCount: snapshot.data!.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                final item = snapshot.data![index];
                return ListTile(
                  leading: Row( mainAxisSize: .min,
                  spacing: 5,
                    children: [
                      Text(item.id.toString()),
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(item.image),
                      ),
                    ],
                  ),
                  title: Text(item.title),
                  subtitle: Text(item.description),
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

import 'package:dars1/http_learning/coffee_http.dart/http_screen.dart';
import 'package:dars1/repositories/http_final_repository.dart';
import 'package:flutter/material.dart';

class HttpCoffee extends StatefulWidget {
  const HttpCoffee({super.key});

  @override
  State<HttpCoffee> createState() => _HttpCoffeeState();
}

class _HttpCoffeeState extends State<HttpCoffee> {
  bool isCreating = false;
  String? error;
  bool isCreated = false;
  Future<void> createCoffee() async {
    try {
      setState(() {
        isCreating = true;
        error = null;
        isCreated = false;
      });
      await HttpFinalRepository().createCoffee(
        description: 'ndcjd',
        title: 'dknkcwnd'
      );
      setState(() {
        isCreating = false;
        isCreated = true;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isCreating = false;
      });
    }
  }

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
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HttpScreen(item: item),
                    ),
                  ),
                  leading: Row(
                    mainAxisSize: .min,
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await createCoffee();
           if (isCreated) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Created')),);
          } else if (error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(error!)));
          }
        },
        child: isCreating
            ? CircularProgressIndicator.adaptive()
            : Icon(Icons.add),
      ),
    );
  }
}

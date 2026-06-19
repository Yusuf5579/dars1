import 'package:dars1/countries/country_creating.dart';
import 'package:dars1/countries/country_editing.dart';
import 'package:dars1/countries/country_screen.dart';
import 'package:dars1/http_learning/User/editing_process.dart';
import 'package:dars1/models/country_model.dart';
import 'package:dars1/repositories/countries_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CountriesScreen extends StatefulWidget {
  const CountriesScreen({super.key});

  @override
  State<CountriesScreen> createState() => _CountriesScreenState();
}

class _CountriesScreenState extends State<CountriesScreen> {
  bool isDeleting = false;
  bool isDeleted = false;
  String? error;

  Future<void> deleteCountry(int id) async {
    try {
      setState(() {
        isDeleting = true;
        error = null;
        isDeleted = false;
      });
      await CountriesRepo().deleteCountry(id);
      setState(() {
        isDeleting = false;
        isDeleted = true;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isDeleting = false;
      });
    }
  }

  Future<void> deletingDialog(Countries country) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete country"),
          content: Text('Are you sure you want to delete ${country.name}?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.blue),
              child: Text('Cancel'),
            ),

            TextButton(
              onPressed: () async {
                 await deleteCountry(country.id);
           if (isDeleted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Deleted')));
            Navigator.pop(context,);
          } else if (error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error')));
          }
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: CountriesRepo().getCountry(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == .waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else if (snapshot.hasData) {
            return GridView.builder(
              itemCount: snapshot.data!.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                final Countries country = snapshot.data![index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CountryScreen(country: country),
                      ),
                    );
                  },
                  child: Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(country.media.flag),
                        fit: .cover,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: .start,
                      children: [
                        Spacer(),
                        IconButton(
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    CountryEditing(country: country),
                              ),
                            );
                            if (result == true) {
                              setState(() {});
                            }
                          },
                          style: IconButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.2,
                            ),
                          ),
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () async {
                          await deletingDialog(country);
                          
                          },
                          style: IconButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.2,
                            ),
                          ),
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CountryCreating()),
          );
          if (result == true) {
            setState(() {});
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

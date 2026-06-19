import 'package:dars1/countries/editingAndCreating.dart';
import 'package:dars1/models/country_model.dart';
import 'package:dars1/repositories/countries_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CountryCreating extends StatefulWidget {
  const CountryCreating({super.key});

  @override
  State<CountryCreating> createState() => _CountryCreatingState();
}

class _CountryCreatingState extends State<CountryCreating> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController capitalController = TextEditingController();
  bool isCreating = false;
  String? error;
  bool isCreated = false;

  Future<void> createCountry({
    required String name,
    required String capital,
  }) async {
    try {
      setState(() {
        isCreating = true;
        error = null;
        isCreated = false;
      });
      final Countries country = Countries(
        abbreviation: 'BE',
        capital: capital,
        currency: 'EUR',
        name: name,
        phone: '998',
        population: 11348159,
        media: Media(
          flag:
              "https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/Flag_of_Belgium.svg/1182px-Flag_of_Belgium.svg.png",
          emblem:
              "https://upload.wikimedia.org/wikipedia/commons/thumb/f/f1/Great_coat_of_arms_of_Belgium.svg/1280px-Great_coat_of_arms_of_Belgium.svg.png",
          orthographic: '',
        ),
        id: 1
      );
      await CountriesRepo().createCountry(country);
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
      appBar: AppBar(title: Text('Create Country'), centerTitle: true),
      body: Padding(
        padding: .all(20),
        child: Column(
          spacing: 10,
          children: [
            Editingandcreating(controller: nameController, hint: 'name'),
            Editingandcreating(controller: capitalController, hint: 'capital'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
         
          await createCountry(
            name: nameController.text,
            capital: capitalController.text,
          );
          if (isCreated) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Created')));
            Navigator.pop(context, true);
          } else if (error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error')));
          }
        },
        label: Text('Create'),
        icon: Icon(Icons.add),
      ),
    );
  }
}

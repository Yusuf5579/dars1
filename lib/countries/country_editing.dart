import 'package:dars1/countries/editingAndCreating.dart';
import 'package:dars1/models/country_model.dart';
import 'package:dars1/repositories/countries_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CountryEditing extends StatefulWidget {
  const CountryEditing({super.key, required this.country});
  final Countries country;
  @override
  State<CountryEditing> createState() => _CountryEditingState();
}

class _CountryEditingState extends State<CountryEditing> {
  TextEditingController nameController = TextEditingController();
  TextEditingController capitalController = TextEditingController();

  bool isEditing = false;
  bool isEdited = false;
  String? error;

  Future<void> editCountry({required String capital, required String name}) async {
    try {
      setState(() {
        isEditing = true;
        error = null;
        isEdited = false;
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
        id: 1,
      );
      await CountriesRepo().editCountry(country, widget.country.id);
      setState(() {
        isEditing = false;
        isEdited = true;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isEditing = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    nameController.text = widget.country.name;
    capitalController.text = widget.country.capital;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit country'), centerTitle: true),
      body: Column(
        children: [
          Editingandcreating(controller: nameController, hint: 'name'),
          Editingandcreating(controller: capitalController, hint: 'capital'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await editCountry(capital : capitalController.text, name:  nameController.text);
           if (isEdited) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Edited')));
            Navigator.pop(context, true);
          } else if (error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error')));
          }
        },
        label: Text('Edit'),
        icon: Icon(Icons.edit),
      ),
    );
  }
}

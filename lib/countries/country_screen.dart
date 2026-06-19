import 'package:dars1/lessons.dart/field.dart';
import 'package:dars1/models/country_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CountryScreen extends StatelessWidget {
  const CountryScreen({super.key, required this.country});
  final Countries country;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(country.name), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Image(image: NetworkImage(country.media.emblem)),
              Image(image: NetworkImage(country.media.flag)),
              Image(image: NetworkImage(country.media.orthographic)),
              Text('abbreviation: ${country.abbreviation}'),
              Text('capital: ${country.capital}'),
              Text('currency: ${country.currency}'),
              Text('population: ${country.population}'),
            ],
          ),
        ),
      ),
    );
  }
}

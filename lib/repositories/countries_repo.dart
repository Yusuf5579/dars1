import 'dart:convert';

import 'package:dars1/models/country_model.dart';
import 'package:http/http.dart' as http;

class CountriesRepo {
  Future<List<Countries>> getCountry() async {
    final response = await http.get(
      Uri.parse('https://api.sampleapis.com/countries/countries'),
      headers: {'Accept': 'application/json'},
    );
    final List data = jsonDecode(response.body);
    final List<Countries> country = data
        .map((e) => Countries.fromJson(e))
        .toList();
    return country;
  }

  Future<void> createCountry(Countries country) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.sampleapis.com/countries/countries'),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode(country.toJson()),
      );
      print(response.statusCode);
      print(response.body);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception(
    'Status: ${response.statusCode}\nBody: ${response.body}',
  );
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> editCountry(Countries country, int id) async {
    try {
      final response = await http.put(
        Uri.parse('https://api.sampleapis.com/countries/countries/$id'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(country.toJson()),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'ERROR';
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteCountry(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('https://api.sampleapis.com/countries/countries/$id'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'ERROR';
      }
    } catch (e) {
      rethrow;
    }
  }
    Future<Countries> getCountryById(int id) async {
    final response = await http.get(
      Uri.parse('https://api.sampleapis.com/countries/countries/$id'),
      headers: {'Accept': 'application/json'},
    );
    final data = jsonDecode(response.body);
    final Countries country = Countries.fromJson(data);
    return country;
  }
}

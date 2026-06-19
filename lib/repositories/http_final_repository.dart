import 'dart:convert';

import 'package:dars1/models/http_final_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HttpFinalRepository {
  Future<List<Item>> getCoffees() async {
    final response = await http.get(
      Uri.parse('https://api.sampleapis.com/coffee/hot'),
      headers: {'Accept': 'application/json'},
    );
    final List data = jsonDecode(response.body);
    final List<Item> items = data
        .map((element) => Item.fromJson(element))
        .toList();
    return items;
  }

  Future<Item> getCoffee(String userId) async {
    final response = await http.get(
      Uri.parse('https://api.sampleapis.com/coffee/hot/$userId'),
      headers: {'Accept': 'application/json'},
    );
    final data = jsonDecode(response.body);
    final Item items = Item.fromJson(data);
    return items;
  }

  Future<void> createCoffee({
    required String title,
    required String description,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(''),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "title": title,
          "description": description,
          "ingredients": ["Espresso", "Ångad mjölk"],
          "image":
              "https://images.unsplash.com/photo-1561882468-9110e03e0f78?auto=format&fit=crop&q=60&w=800&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fGxhdHRlfGVufDB8fDB8fHww",
        }),
      );
      print(response.statusCode);

       if (response.statusCode != 200 && response.statusCode != 201) {
        throw '';
       }
    } catch (e) {
            throw 'error';
    } 
  }
     Future<void> deleteCoffee({
    required String coffeeId,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse('https://api.sampleapis.com/coffee/hot/$coffeeId'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        }
      );
    //   if (response.statusCode != 200 && response.statusCode != 201) {
    //     throw 'Server xatosi: ${response.statusCode}'; // ← 1. throw
    //   }
    } catch (e) {
      throw 'Xatolik yuz berdi: $e'; // ← 2. catch dan throw (Screen ga uzatadi)
    }
  }
}

import 'dart:convert';

import 'package:dars1/models/atAll_model.dart';
import 'package:http/http.dart' as http;

class AtallRepo {
  Future<List<Devices>> getDevice() async {
    final response = await http.get(
      Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/electronics'),
      headers: {'Accept': 'application/json'},
    );
    final List data = jsonDecode(response.body);
    final List<Devices> devise = data.map((e) => Devices.fromJson(e)).toList();
    return devise;
  }

  Future<void> createDevice({
    required String name,
    required String type,
  
  }) async {
    try {
      final response = await http.post(
        Uri.parse(''),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "name": "Redmi",
          "image":
              "https://picsum.photos/seed/nKfSJE/1187/3380?grayscale&blur=8",
          "type": type,
          "price": 220,
        }),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'error';
      }
    } catch (e) {
      throw 'ERROR';
    }
  }

  Future<void> editDevice({
    required String name,
    required String type,
    required String deviseId,
  }) async {
    try {
      final response = await http.put(
        Uri.parse(
          'https://68a9cff5b115e67576ec277d.mockapi.io/electronics/$deviseId',
        ),
        headers: {
          "Accept": "application/json",
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "name": name,
          "image":
              "https://picsum.photos/seed/nKfSJE/1187/3380?grayscale&blur=8",
          "type": type,
          "price": 220,
        }),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'error';
      }
    } catch (e) {
      throw 'ERROR';
    }
  }

  Future<void> deleteDevice({required String deviseId}) async {
    try {
      final response = await http.delete(
        Uri.parse(
          'https://68a9cff5b115e67576ec277d.mockapi.io/electronics/$deviseId',
        ),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'error';
      }
    } catch (e) {
        throw 'ERROR';
    }
  }
}

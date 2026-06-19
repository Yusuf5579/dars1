import 'dart:convert';

import 'package:dars1/models/user_model.dart';
import 'package:http/http.dart' as http;

class UserRepo {
  Future<List<Users>> getUser() async {
    final response = await http.get(
      Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/users'),
      headers: {'Accept': 'application/json'},
    );
    final List data = jsonDecode(response.body);
    final List<Users> user = data.map((e) => Users.fromJson(e)).toList();
    return user;
  }

  Future<void> createUser(
  Users user
  ) async {
    try {
      final response = await http.post(
        Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/users'),
        headers: {
          "accept": "application/json",
          "Content-Type": "application/json",
        },
      body: jsonEncode(user.toJson()),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'ERROR';
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> editUser(Users user, String id ) async {
    try {
      final response = await http.put(
        Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/users/$id'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(user.toJson()),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw 'ERROR';
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteUser(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/users/$id'),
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
}

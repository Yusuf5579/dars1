import 'dart:convert';

import 'package:dars1/models/http_exp_model.dart';
import 'package:http/http.dart' as http;
class HttpExpRepository {
  Future<List<Tool>> getPost () async {
   final responce = await http.get(
    Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/users'),
    headers: {'Accept' : 'application/json'}
    );
    final List data = jsonDecode(responce.body);
    final List<Tool> tools = data.map((e) => Tool.fromJson(e),).toList();
    return tools;
  }
}
import 'dart:convert';
import 'package:dars1/models/http_full_model.dart';
import 'package:http/http.dart' as http;

class HttpFullRepository {
  Future<List<Malumot>> getPost() async {
    final http.Response response = await http.get(
      Uri.parse('https://68a9cff5b115e67576ec277d.mockapi.io/electronics'),
      headers: {'Accept': 'application/json'},
    );
    final List data = jsonDecode(response.body);
    final List<Malumot> malumotlar = data.map((element) => Malumot.fromJson(element),).toList();

   

    // for (var malumot in data) {
    //   malumotlar.add(
    //     Malumot(
    //       name: malumot['name'],
    //       image: malumot['image'],
    //       type: malumot['type'],
    //       price: malumot['price'],
    //       // id: malumot['id']
    //       id: int.tryParse(malumot['id'].toString()) ?? 0,
    //     ),
    //   );
    // }

    // data.forEach((malumot) => malumotlar.add(Malumot( name: malumot['name'],
    //       image: malumot['image'],
    //       type: malumot['type'],
    //       price: malumot['price'],
    //       // id: malumot['id']
    //       id:int.tryParse( malumot['id'].toString()) ?? 0,)),);

    // for (var i = 0; i < data.length; i++) {
    //   malumotlar.add(
    //     Malumot(
    //       name: data[i]['name'],
    //       image: data[i]['image'],
    //       type: data[i]['type'],
    //       price: data[i]['price'],
    //       // id: data[i]['id']
    //       id:int.tryParse( data[i]['id'].toString()) ?? 0,
    //     ),
    //   );
    // }
    return malumotlar;
  }
}

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latihanresponsi/Models/models.dart';

class AmiiboService {
  final String baseUrl = "https://www.amiiboapi.com/api/amiibo";

  Future<List<Amiibo>> getAllAmiibo() async {
    final res = await http.get(Uri.parse(baseUrl));

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      List list = data['amiibo'];
      return list.map((e) => Amiibo.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch data");
    }
  }
}

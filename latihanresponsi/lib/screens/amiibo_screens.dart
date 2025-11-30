import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latihanresponsi/Models/models.dart';

class AmiiboService {
  static const baseUrl = "https://www.amiiboapi.com/api/amiibo";

  static Future<List<Amiibo>> fetchAmiibos() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body)['amiibo'] as List;
      return data.map((e) => Amiibo.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }
}

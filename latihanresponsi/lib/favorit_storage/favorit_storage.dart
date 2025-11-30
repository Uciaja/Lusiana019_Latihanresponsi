import 'dart:convert';

import 'package:latihanresponsi/Models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteStorage {
  static const key = "favorite_list";

  static Future<List<Amiibo>> getFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(key) ?? [];
    return data.map((e) => Amiibo.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> saveFavorite(List<Amiibo> list) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = list.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(key, encoded);
  }
}


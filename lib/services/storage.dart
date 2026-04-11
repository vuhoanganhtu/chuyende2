import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/diary.dart';

class StorageService {
  static const key = "diary";

  static Future<List<Diary>> get() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(key);
    if (data == null) return [];

    return data.map((e) => Diary.fromJson(jsonDecode(e))).toList();
  }

  static Future save(List<Diary> list) async {
    final prefs = await SharedPreferences.getInstance();
    final data = list.map((e) => jsonEncode(e.toJson())).toList();
    prefs.setStringList(key, data);
  }
}
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  /// Save JSON data under a dynamic key
  Future<void> saveJson(String key, Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(data);
    await prefs.setString(key, jsonString);
  }

  /// Retrieve JSON data using a dynamic key
  Future<Map<String, dynamic>?> getJson(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }

  /// Optional: Clear JSON data for a specific key
  Future<void> clearJson(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}

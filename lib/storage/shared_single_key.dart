import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SingleKeyStorageService {
  static const String _jsonKey = 'my_json_data';

  /// Save a Map<String, dynamic> as JSON string
  Future<void> saveJson(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(data);
    await prefs.setString(_jsonKey, jsonString);
  }

  /// Retrieve JSON string and decode to Map<String, dynamic>
  Future<Map<String, dynamic>?> getJson() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_jsonKey);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }

  /// Optional: Clear stored JSON
  Future<void> clearJson() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_jsonKey);
  }
}

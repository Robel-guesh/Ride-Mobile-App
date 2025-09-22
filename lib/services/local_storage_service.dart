import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static Future<void> saveMyLocation(myLocation) async {
    final locationData = await SharedPreferences.getInstance();
    await locationData.setString('myLocation', myLocation);
  }

  static Future<String?>? getMyLocation() async {
    final newLocation = await SharedPreferences.getInstance();
    String? myLocation = newLocation.getString('myLocation');
    return myLocation;
  }

  // Save decoded token (map)
  static Future<void> saveDecodedToken(
    Map<String, dynamic> decodedToken,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    String jsonToken = jsonEncode(decodedToken);
    await prefs.setString("token", jsonToken);
  }

  // Load decoded token (map)
  static Future<Map<String, dynamic>?> getDecodedToken() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonToken = prefs.getString("token");
    return jsonDecode(jsonToken!);
  }

  // Clear storage
  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/decision.dart';

class StorageService {
  static const String _decisionsKey = 'decisions';

  Future<List<Decision>> loadDecisions() async {
    final prefs = await SharedPreferences.getInstance();
    final String? decisionsJson = prefs.getString(_decisionsKey);
    
    if (decisionsJson == null) {
      return [];
    }
    
    final List<dynamic> decoded = json.decode(decisionsJson);
    return decoded.map((json) => Decision.fromJson(json)).toList();
  }

  Future<void> saveDecisions(List<Decision> decisions) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(
      decisions.map((d) => d.toJson()).toList(),
    );
    await prefs.setString(_decisionsKey, encoded);
  }

  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/session.dart';

class StorageService {
  static late SharedPreferences prefs;

  // Initialize local storage
  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  // Save settings
  static Future<void> saveSettings(
    int focus,
    int shortBreak,
    int longBreak,
    bool darkMode,
  ) async {
    final results = await Future.wait([
      prefs.setInt('focus', focus),
      prefs.setInt('shortBreak', shortBreak),
      prefs.setInt('longBreak', longBreak),
      prefs.setBool('darkMode', darkMode),
    ]);

    if (results.contains(false)) {
      throw Exception('Could not save settings');
    }
  }

  // Read settings
  static int getFocus() {
    return prefs.getInt('focus') ?? 25;
  }

  static int getShortBreak() {
    return prefs.getInt('shortBreak') ?? 5;
  }

  static int getLongBreak() {
    return prefs.getInt('longBreak') ?? 15;
  }

  static bool getDarkMode() {
    return prefs.getBool('darkMode') ?? false;
  }

  // Save a completed session
  static Future<void> saveSession(Session session) async {
    List<String> sessions =
        prefs.getStringList('sessions') ?? [];

    sessions.insert(0, jsonEncode(session.toJson()));

    bool saved = await prefs.setStringList(
      'sessions',
      sessions,
    );

    if (!saved) {
      throw Exception('Could not save session');
    }
  }

  // Read completed sessions
  static List<Session> getSessions() {
    List<String> data =
        prefs.getStringList('sessions') ?? [];

    return data.map((item) {
      return Session.fromJson(jsonDecode(item));
    }).toList();
  }
}
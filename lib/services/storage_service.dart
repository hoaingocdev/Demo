import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String pantryKey = 'pantry_items';
  static const String onboardingKey = 'onboarding_completed';

  Future<List<String>> loadPantry() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(pantryKey) ?? <String>[];
  }

  Future<void> savePantry(List<String> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(pantryKey, items);
  }

  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(onboardingKey) ?? false;
  }

  Future<void> setOnboardingCompleted(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(onboardingKey, value);
  }
}
import 'package:shared_preferences/shared_preferences.dart';

/// Локальное сохранение прогресса: выполненные задачи и выпитая вода.
class StorageService {
  static const _completedKey = 'completed_tasks';
  static const _waterKey = 'water_ml';

  Future<void> saveCompletedTasks(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedKey, ids.toList());
  }

  Future<Set<String>> loadCompletedTasks() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? []).toSet();
  }

  Future<void> saveWaterMl(int ml) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_waterKey, ml);
  }

  Future<int> loadWaterMl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_waterKey) ?? 0;
  }
}
import 'package:flutter/material.dart';
import '../models/daily_task.dart';

/// Тестовые данные главного экрана.
class MockData {
  static const waterGoalMl = 2100;
  static const dayScore = 1;
  static const dayScoreMax = 100;
  static const caloriesEaten = 0;
  static const caloriesBurned = 0;
  static const caloriesLeft = 1510;

  static const cycleLabel = 'Цикл 1';
  static const programTitle = 'Убрать жир, сохранить формы';
  static const currentDay = 12;
  static const totalDays = 90;

  static const dayTip = 'Отстаёшь — ещё можно успеть: Добавь белок в завтрак';

  static String liters(num value) =>
      value.toStringAsFixed(1).replaceAll('.', ',');

  static List<DailyTask> dayTasks() => [
    DailyTask(
      id: 'protein',
      title: 'Съешь не менее 120 г белка',
      icon: Icons.egg_alt_outlined,
      iconBackground: const Color(0xFFFBDDE7),
      iconColor: const Color(0xFFC2185B),
      remainingLabel: 'осталось 120 г',
    ),
    DailyTask(
      id: 'steps',
      title: 'Пройди 6 000 шагов',
      icon: Icons.directions_walk,
      iconBackground: const Color(0xFFE3F2FD),
      iconColor: const Color(0xFF1976D2),
      remainingLabel: 'осталось 5 847',
    ),
    DailyTask(
      id: 'water',
      title: 'Выпей 2 100 мл воды',
      icon: Icons.water_drop_outlined,
      iconBackground: const Color(0xFFE3F0FC),
      iconColor: const Color(0xFF1E88E5),
      remainingLabel: 'осталось 2,1 л',
    ),
    DailyTask(
      id: 'fiber',
      title: 'Съешь не менее 21 г клетчатки',
      icon: Icons.eco_outlined,
      iconBackground: const Color(0xFFE8F5E9),
      iconColor: const Color(0xFF43A047),
      remainingLabel: 'осталось 21 г',
    ),
    DailyTask(
      id: 'breakfast_protein',
      title: 'Добавь белок в завтрак',
      icon: Icons.flag_outlined,
      iconBackground: const Color(0xFFECEFF1),
      iconColor: const Color(0xFF455A64),
      remainingLabel: '',
    ),
  ];
}
import 'package:flutter/material.dart';

class DailyTask {
  final String id;
  final String title;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  String remainingLabel;
  bool isCompleted;

  DailyTask({
    required this.id,
    required this.title,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.remainingLabel,
    this.isCompleted = false,
  });
}
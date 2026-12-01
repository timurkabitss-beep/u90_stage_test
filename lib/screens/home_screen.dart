import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/daily_task.dart';
import '../services/storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/day_plan_section.dart';
import '../widgets/day_score_card.dart';
import '../widgets/log_actions_card.dart';
import '../widgets/program_progress.dart';

/// Главный экран «Сегодня».
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _waterTaskId = 'water';

  final _storage = StorageService();

  List<DailyTask> _tasks = [];
  int _waterMl = 0;
  bool _loaded = false;

  int get _doneCount => _tasks.where((t) => t.isCompleted).length;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final tasks = MockData.dayTasks();
    final completed = await _storage.loadCompletedTasks();
    final water = await _storage.loadWaterMl();

    for (final task in tasks) {
      task.isCompleted = completed.contains(task.id);
    }

    setState(() {
      _tasks = tasks;
      _waterMl = water;
      _applyWaterToTask();
      _loaded = true;
    });
  }

  Future<void> _toggleTask(String id) async {
    setState(() {
      final task = _tasks.firstWhere((t) => t.id == id);
      task.isCompleted = !task.isCompleted;
    });
    await _storage.saveCompletedTasks(
      _tasks.where((t) => t.isCompleted).map((t) => t.id).toSet(),
    );
  }

  Future<void> _addWater(int ml) async {
    final goal = MockData.waterGoalMl;
    final next = _waterMl + ml;
    setState(() {
      _waterMl = next > goal ? goal : next;
      _applyWaterToTask();
    });
    await _storage.saveWaterMl(_waterMl);
  }

  /// Подпись «осталось …» трекера воды.
  String get _waterRemainingLabel {
    final remaining = MockData.waterGoalMl - _waterMl;
    if (remaining <= 0) return 'выполнено';
    return 'осталось ${MockData.liters(remaining / 1000)} л';
  }

  /// Синхронизация: выпитая вода влияет на задачу «Выпей 2 100 мл воды».
  void _applyWaterToTask() {
    for (final task in _tasks) {
      if (task.id == _waterTaskId) {
        task.remainingLabel = _waterRemainingLabel;
      }
    }
  }

  void _openActionSheet(String action) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                action,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text),
              ),
              const SizedBox(height: 10),
              const Text(
                'Демо-режим: здесь откроется выбранное действие. '
                    'Камера, галерея и микрофон не подключены.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 18),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: AppColors.text),
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Понятно'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNavBar(),
      body: SafeArea(
        child: !_loaded
            ? const Center(child: CircularProgressIndicator())
            : ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          children: [
            const AppHeader(),
            const SizedBox(height: 10),
            const ProgramProgress(
              cycleLabel: MockData.cycleLabel,
              title: MockData.programTitle,
              currentDay: MockData.currentDay,
              totalDays: MockData.totalDays,
            ),
            const SizedBox(height: 14),
            const DayScoreCard(),
            const SizedBox(height: 14),
            LogActionsCard(
              waterMl: _waterMl,
              waterRemainingLabel: _waterRemainingLabel,
              onAddWater: _addWater,
              onActionTap: _openActionSheet,
            ),
            const SizedBox(height: 22),
            DayPlanSection(
              tasks: _tasks,
              doneCount: _doneCount,
              onToggle: _toggleTask,
            ),
          ],
        ),
      ),
    );
  }
}
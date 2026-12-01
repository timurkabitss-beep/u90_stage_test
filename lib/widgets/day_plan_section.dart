import 'package:flutter/material.dart';
import '../models/daily_task.dart';
import '../theme/app_colors.dart';
import 'task_tile.dart';

/// Секция «План на день»: заголовок со счётчиком и список задач.
class DayPlanSection extends StatelessWidget {
  final List<DailyTask> tasks;
  final int doneCount;
  final ValueChanged<String> onToggle;

  const DayPlanSection({
    super.key,
    required this.tasks,
    required this.doneCount,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('План на день',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
            const Spacer(),
            Text(
              '$doneCount из ${tasks.length} выполнено',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, 4)),
            ],
          ),
          child: Column(
            children: tasks
                .map((task) => TaskTile(task: task, onToggle: onToggle))
                .toList(),
          ),
        ),
      ],
    );
  }
}
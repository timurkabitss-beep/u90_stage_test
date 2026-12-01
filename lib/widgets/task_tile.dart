import 'package:flutter/material.dart';
import '../models/daily_task.dart';
import '../theme/app_colors.dart';

/// Строка задачи плана на день: иконка, название, «осталось», чекбокс.
class TaskTile extends StatelessWidget {
  final DailyTask task;
  final ValueChanged<String> onToggle;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onToggle(task.id),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: task.iconBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(task.icon, color: task.iconColor, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                task.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.text),
              ),
            ),
            if (task.remainingLabel.isNotEmpty) ...[
              const SizedBox(width: 8),
              Text(
                task.remainingLabel,
                style: TextStyle(fontSize: 12.5, color: Colors.grey.shade500),
              ),
            ],
            const SizedBox(width: 10),
            _TaskCheckbox(checked: task.isCompleted),
          ],
        ),
      ),
    );
  }
}

class _TaskCheckbox extends StatelessWidget {
  final bool checked;

  const _TaskCheckbox({required this.checked});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: checked ? AppColors.pink : Colors.transparent,
        border: Border.all(
          color: checked ? AppColors.pink : const Color(0xFF9AA4B2),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(7),
      ),
      child: checked
          ? const Icon(Icons.check, size: 16, color: Colors.white)
          : null,
    );
  }
}
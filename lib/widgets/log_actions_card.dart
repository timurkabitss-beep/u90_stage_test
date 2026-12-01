import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'log_action_button.dart';
import 'water_tracker.dart';

/// Карточка «Записать»: кнопки действий + трекер воды.
class LogActionsCard extends StatelessWidget {
  final int waterMl;
  final String waterRemainingLabel;
  final ValueChanged<int> onAddWater;
  final ValueChanged<String> onActionTap;

  const LogActionsCard({
    super.key,
    required this.waterMl,
    required this.waterRemainingLabel,
    required this.onAddWater,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('Записать',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.text)),
              Spacer(),
              Text('История ›',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Еда, напитки и активность — как удобнее',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              LogActionButton(
                label: 'Снять',
                icon: const Icon(Icons.camera_alt_outlined, color: AppColors.pink, size: 26),
                onTap: () => onActionTap('Снять'),
              ),
              LogActionButton(
                label: 'Галерея',
                icon: const Icon(Icons.image_outlined, color: AppColors.pink, size: 26),
                onTap: () => onActionTap('Галерея'),
              ),
              LogActionButton(
                label: 'Голос',
                icon: const Icon(Icons.mic_none, color: AppColors.pink, size: 26),
                onTap: () => onActionTap('Голос'),
              ),
              LogActionButton(
                label: 'Текст',
                icon: const Text('T',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.pink)),
                onTap: () => onActionTap('Текст'),
              ),
              LogActionButton(
                label: 'Избранное',
                icon: const Icon(Icons.star_outline, color: AppColors.pink, size: 26),
                onTap: () => onActionTap('Избранное'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 14),
          WaterTracker(
            waterMl: waterMl,
            remainingLabel: waterRemainingLabel,
            onAdd: onAddWater,
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_colors.dart';

/// Карточка «Оценка дня»: балл 1/100, съедено, активность, остаток ккал.
class DayScoreCard extends StatelessWidget {
  const DayScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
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
          const Text(
            'Оценка дня',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.text),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '${MockData.dayScore}',
                    style: TextStyle(fontSize: 60, fontWeight: FontWeight.w800, color: AppColors.green),
                  ),
                  Text(
                    '/${MockData.dayScoreMax}',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Container(width: 1, height: 88, color: AppColors.divider),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  children: [
                    _StatRow(
                      icon: Icons.local_fire_department,
                      color: Color(0xFFE53935),
                      label: 'Съедено',
                      value: '${MockData.caloriesEaten} ккал',
                    ),
                    SizedBox(height: 10),
                    _StatRow(
                      icon: Icons.directions_run,
                      color: Color(0xFF1E88E5),
                      label: 'Активность',
                      value: '${MockData.caloriesBurned} ккал',
                    ),
                    SizedBox(height: 10),
                    _LeftCaloriesRow(),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            MockData.dayTip,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _StatRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
          ],
        ),
      ],
    );
  }
}

class _LeftCaloriesRow extends StatelessWidget {
  const _LeftCaloriesRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(radius: 11, backgroundColor: AppColors.pinkSoft),
        const SizedBox(width: 12),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(
                text: '1 510 ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text),
              ),
              TextSpan(
                text: 'ккал осталось',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
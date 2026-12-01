import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Строка прогресса программы: «Цикл 1 · … · День 12 из 90» + зелёная полоса.
class ProgramProgress extends StatelessWidget {
  final String cycleLabel;
  final String title;
  final int currentDay;
  final int totalDays;

  const ProgramProgress({
    super.key,
    required this.cycleLabel,
    required this.title,
    required this.currentDay,
    required this.totalDays,
  });

  @override
  Widget build(BuildContext context) {
    final fraction = currentDay / totalDays;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$cycleLabel · $title · День $currentDay из $totalDays',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final trackWidth = constraints.maxWidth;
            return Stack(
              children: [
                Container(
                  height: 3,
                  width: trackWidth,
                  decoration: BoxDecoration(
                    color: AppColors.track,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  height: 3,
                  width: trackWidth * fraction,
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
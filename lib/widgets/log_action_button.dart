import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Одна кнопка записи: квадратная обводка с иконкой и подписью.
class LogActionButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  const LogActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.pink.withOpacity(0.5), width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: icon),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: AppColors.text),
            ),
          ],
        ),
      ),
    );
  }
}
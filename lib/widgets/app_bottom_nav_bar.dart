import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Закреплённая нижняя навигация: Сегодня, Круг, сердце (центр),
/// Прогресс, Чаты.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74,
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            const Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _NavItem(
                    icon: Icons.home,
                    label: 'Сегодня',
                    color: AppColors.pink,
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    icon: Icons.people_outline,
                    label: 'Круг',
                    badge: 7,
                    color: AppColors.text,
                  ),
                ),
                Expanded(child: SizedBox()), // место под центральное сердце
                Expanded(
                  child: _NavItem(
                    icon: Icons.trending_up,
                    label: 'Прогресс',
                    color: AppColors.text,
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    icon: Icons.chat_bubble_outline,
                    label: 'Чаты',
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
            Positioned(
              top: -22,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.favorite,
                    size: 58, color: Color(0xFFFF5A76)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final int? badge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.color,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 26, color: color),
        const SizedBox(height: 3),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );

    if (badge == null) return content;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: content,
        ),
        Positioned(
          right: 22,
          top: 2,
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: AppColors.pink,
              shape: BoxShape.circle,
            ),
            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
            child: Text(
              '$badge',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 8.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
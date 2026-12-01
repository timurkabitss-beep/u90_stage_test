import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_colors.dart';

/// Трекер воды: прогресс дня, слайдер объёма и кнопка добавления.
class WaterTracker extends StatefulWidget {
  final int waterMl;
  final String remainingLabel;
  final ValueChanged<int> onAdd;

  const WaterTracker({
    super.key,
    required this.waterMl,
    required this.remainingLabel,
    required this.onAdd,
  });

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker> {
  static const _minMl = 50;
  static const _maxMl = 500;
  static const _stepMl = 50;

  double _selectedMl = 150;

  @override
  Widget build(BuildContext context) {
    final goal = MockData.waterGoalMl;
    final drunk = widget.waterMl >= goal ? goal : widget.waterMl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Вода ${MockData.liters(drunk / 1000)} / ${MockData.liters(goal / 1000)} л · ${widget.remainingLabel}',
          style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            SizedBox(
              width: 52,
              child: Text(
                '${_selectedMl.round()} мл',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text),
              ),
            ),
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 5,
                  activeTrackColor: AppColors.blue,
                  inactiveTrackColor: AppColors.blueSoft,
                  thumbColor: AppColors.blue,
                  overlayColor: AppColors.blue.withOpacity(0.15),
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 11),
                ),
                child: Slider(
                  value: _selectedMl,
                  min: _minMl.toDouble(),
                  max: _maxMl.toDouble(),
                  divisions: (_maxMl - _minMl) ~/ _stepMl,
                  onChanged: (value) => setState(() => _selectedMl = value),
                ),
              ),
            ),
            const SizedBox(width: 6),
            InkWell(
              onTap: () => widget.onAdd(_selectedMl.round()),
              borderRadius: BorderRadius.circular(26),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.blue, width: 1.5),
                ),
                child: const Icon(Icons.local_drink_outlined, color: AppColors.blue, size: 24),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
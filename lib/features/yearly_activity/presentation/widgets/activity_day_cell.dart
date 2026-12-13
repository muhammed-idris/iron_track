import 'package:material_ui/material_ui.dart';
import 'package:iron_track/core/constants/colors_manager.dart';
import 'package:iron_track/core/theme/theme_context.dart';
import '../../domain/entities/daily_activity.dart';

/// Single square cell representing whether a workout occurred on a given day.
class ActivityDayCell extends StatelessWidget {
  const ActivityDayCell({
    super.key,
    required this.date,
    this.activity,
    this.size = 11.5,
    this.spacing = 3.0,
  });

  final DateTime date;
  final DailyActivity? activity;
  final double size;
  final double spacing;

  Color _getCellColor(BuildContext context, bool isActive) {
    if (isActive) return AppColor.primary;

    return context.isDarkTheme
        ? context.glass.mutedBorder.withValues(alpha: 0.25)
        : Colors.grey.shade300;
  }

  String _formatTooltip() {
    final d = '${date.day}/${date.month}/${date.year}';
    final act = activity;
    if (act == null || !act.hasActivity) {
      return '$d: No workouts';
    }
    return '$d: ${act.totalExercises} exercises, ${act.totalSets} sets (${act.totalVolume.toStringAsFixed(0)} kg)';
  }

  @override
  Widget build(BuildContext context) {
    final isActive = activity?.hasActivity ?? false;
    final color = _getCellColor(context, isActive);

    final cell = Container(
      width: size,
      height: size,
      margin: EdgeInsets.all(spacing / 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2.5),
        boxShadow: isActive
            ? [
          BoxShadow(
            color: AppColor.primary.withValues(alpha: 0.4),
            blurRadius: 3,
            spreadRadius: 0.5,
          ),
        ]
            : null,
      ),
    );

    return Tooltip(
      message: _formatTooltip(),
      preferBelow: false,
      verticalOffset: 12,
      textStyle: context.text.bodySmall.copyWith(
        color: Colors.white,
        fontSize: 11,
      ),
      decoration: BoxDecoration(
        color: AppColor.grey900,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.glass.mutedBorder,
          width: 1,
        ),
      ),
      child: cell,
    );
  }
}
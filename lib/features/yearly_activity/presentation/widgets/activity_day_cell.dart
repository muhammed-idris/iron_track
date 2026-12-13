import 'package:material_ui/material_ui.dart';
import 'package:iron_track/core/constants/colors_manager.dart';
import 'package:iron_track/core/theme/theme_context.dart';
import '../../domain/entities/daily_activity.dart';

/// Single square cell representing daily workout activity intensity (Levels 0 to 4).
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

  Color _getIntensityColor(BuildContext context, int intensity) {
    final glass = context.glass;
    final isDark = context.isDarkTheme;

    switch (intensity) {
      case 1:
        return const Color(0xFF5E0B1B); // Low activity: subtle red
      case 2:
        return const Color(0xFF9E0C26); // Moderate activity: medium red
      case 3:
        return const Color(0xFFD60A30); // High activity: bright red
      case 4:
        return AppColor.primary; // Very high activity: strongest red #E8002D
      case 0:
      default:
        return isDark
            ? glass.mutedBorder.withValues(alpha: 0.25)
            : Colors.grey.shade300;
    }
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
    final intensity = activity?.intensity ?? 0;
    final color = _getIntensityColor(context, intensity);

    final cell = Container(
      width: size,
      height: size,
      margin: EdgeInsets.all(spacing / 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2.5),
        boxShadow: intensity == 4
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

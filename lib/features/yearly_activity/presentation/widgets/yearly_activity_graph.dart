import 'package:gap/gap.dart';
import 'package:iron_track/core/theme/theme_context.dart';
import 'package:material_ui/material_ui.dart';
import '../../domain/entities/daily_activity.dart';
import 'activity_day_cell.dart';

/// Contribution heatmap grid grouped into spaced monthly blocks (Jan–Dec).
class YearlyActivityGraph extends StatelessWidget {
  const YearlyActivityGraph({
    super.key,
    required this.year,
    required this.activityMap,
    this.isExpanded = false,
    this.cellSize = 11.5,
    this.cellSpacing = 3.0,
    this.monthSpacing = 12.0,
  });

  final int year;
  final Map<DateTime, DailyActivity> activityMap;
  final bool isExpanded;
  final double cellSize;
  final double cellSpacing;
  final double monthSpacing;

  double get _columnWidth => cellSize + cellSpacing;

  static const _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final labelStyle = context.text.overline.copyWith(
      color: glass.hintText,
      fontSize: 9,
      fontWeight: FontWeight.w600,
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var month = 1; month <= 12; month++) ...[
            if (month > 1) SizedBox(width: monthSpacing),
            _buildMonthBlock(month, labelStyle),
          ],
        ],
      ),
    );
  }

  Widget _buildMonthBlock(int month, TextStyle labelStyle) {
    final firstDay = DateTime(year, month, 1);
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final startOffset = firstDay.weekday % 7;
    final columnCount = ((startOffset + daysInMonth) / 7).ceil();

    final columns = List.generate(
      columnCount,
      (_) => List<DateTime?>.filled(7, null),
    );

    for (var day = 1; day <= daysInMonth; day++) {
      final index = startOffset + (day - 1);
      columns[index ~/ 7][index % 7] = DateTime(year, month, day);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 15,
          child: Text(_monthNames[month - 1], style: labelStyle),
        ),
        const Gap(4),
        Row(
          children: [
            for (var col = 0; col < columnCount; col++)
              Column(
                children: [
                  for (var row = 0; row < 7; row++)
                    _buildCell(columns[col][row]),
                ],
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildCell(DateTime? date) {
    if (date == null) {
      return SizedBox(width: _columnWidth, height: _columnWidth);
    }
    return ActivityDayCell(
      date: date,
      activity: activityMap[date],
      size: cellSize,
      spacing: cellSpacing,
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:gap/gap.dart';
import 'package:iron_track/core/theme/theme_context.dart';
import '../../domain/entities/daily_activity.dart';
import 'activity_day_cell.dart';
import 'activity_month_labels.dart';

/// Full contribution graph grid organized into weekly columns with month headers and weekday labels.
class YearlyActivityGraph extends StatelessWidget {
  const YearlyActivityGraph({
    super.key,
    required this.year,
    required this.activityMap,
    this.isExpanded = false,
    this.cellSize = 11.5,
    this.cellSpacing = 3.0,
  });

  final int year;
  final Map<DateTime, DailyActivity> activityMap;
  final bool isExpanded;
  final double cellSize;
  final double cellSpacing;

  double get _columnWidth => cellSize + cellSpacing;

  static const _weekdayLabels = ['', 'Mon', '', 'Wed', '', 'Fri', ''];

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final firstDayOfYear = DateTime(year, 1, 1);
    final lastDayOfYear = DateTime(year, 12, 31);
    final daysInYear = lastDayOfYear.difference(firstDayOfYear).inDays + 1;

    // Sunday = 0, Mon = 1, ..., Sat = 6
    final startWeekdayOffset = firstDayOfYear.weekday % 7;
    final totalColumns = ((startWeekdayOffset + daysInYear) / 7).ceil();

    // Map each cell to a date
    final List<List<DateTime?>> weekColumns = List.generate(
      totalColumns,
      (_) => List<DateTime?>.filled(7, null),
    );

    for (var i = 0; i < daysInYear; i++) {
      final date = DateTime(year, 1, 1).add(Duration(days: i));
      final cellIndex = startWeekdayOffset + i;
      final col = cellIndex ~/ 7;
      final row = cellIndex % 7;
      if (col < totalColumns) {
        weekColumns[col][row] = DateTime(year, date.month, date.day);
      }
    }

    Widget graphContent = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Weekday labels (Sun - Sat)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20), // Height offset for month header row
            for (var row = 0; row < 7; row++) ...[
              SizedBox(
                height: _columnWidth,
                child: Center(
                  child: Text(
                    _weekdayLabels[row],
                    style: context.text.overline.copyWith(
                      color: glass.hintText,
                      fontSize: 9,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const Gap(6),
        // Graph grid area
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ActivityMonthLabels(
                  year: year,
                  columnWidth: _columnWidth,
                  startWeekdayOffset: startWeekdayOffset,
                ),
                const Gap(4),
                Row(
                  children: [
                    for (var col = 0; col < totalColumns; col++) ...[
                      Column(
                        children: [
                          for (var row = 0; row < 7; row++) ...[
                            _buildCell(weekColumns[col][row]),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        graphContent,
      ],
    );
  }

  Widget _buildCell(DateTime? date) {
    if (date == null) {
      return SizedBox(width: _columnWidth, height: _columnWidth);
    }
    final activity = activityMap[date];
    return ActivityDayCell(
      date: date,
      activity: activity,
      size: cellSize,
      spacing: cellSpacing,
    );
  }
}

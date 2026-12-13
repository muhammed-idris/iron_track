import 'package:material_ui/material_ui.dart';
import 'package:iron_track/core/theme/theme_context.dart';

/// Month name header row aligned to weekly columns of the yearly activity graph.
class ActivityMonthLabels extends StatelessWidget {
  const ActivityMonthLabels({
    super.key,
    required this.year,
    required this.columnWidth,
    required this.startWeekdayOffset,
  });

  final int year;
  final double columnWidth;
  final int startWeekdayOffset;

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

    // Determine the week column index for the 1st day of each month
    final Map<int, int> monthStartColumns = {};

    for (var m = 1; m <= 12; m++) {
      final firstOfMonth = DateTime(year, m, 1);
      final dayOfYear =
          firstOfMonth.difference(DateTime(year, 1, 1)).inDays;
      final columnIndex = (startWeekdayOffset + dayOfYear) ~/ 7;
      monthStartColumns[m] = columnIndex;
    }

    final totalColumns =
        ((startWeekdayOffset + (DateTime(year, 12, 31).difference(DateTime(year, 1, 1)).inDays + 1)) / 7).ceil();

    return SizedBox(
      height: 18,
      width: totalColumns * columnWidth,
      child: Stack(
        children: [
          for (var m = 1; m <= 12; m++) ...[
            Positioned(
              left: (monthStartColumns[m] ?? 0) * columnWidth,
              child: Text(
                _monthNames[m - 1],
                style: context.text.overline.copyWith(
                  color: glass.hintText,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

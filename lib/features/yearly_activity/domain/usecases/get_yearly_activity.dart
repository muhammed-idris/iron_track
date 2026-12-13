import '../entities/daily_activity.dart';
import '../../data/repositories/yearly_activity_repository.dart';

/// Output result containing activity map and summary metrics for a year.
class YearlyActivityData {
  final int year;
  final Map<DateTime, DailyActivity> activityMap;
  final int activeDaysCount;
  final int totalSets;
  final double totalVolume;

  const YearlyActivityData({
    required this.year,
    required this.activityMap,
    required this.activeDaysCount,
    required this.totalSets,
    required this.totalVolume,
  });
}

/// Use case to fetch and calculate yearly activity metrics.
class GetYearlyActivity {
  final YearlyActivityRepository repository;

  GetYearlyActivity(this.repository);

  Future<YearlyActivityData> execute(int year) async {
    final activityMap = await repository.getYearlyActivity(year);

    int activeDays = 0;
    int totalSets = 0;
    double totalVolume = 0.0;

    for (final activity in activityMap.values) {
      if (activity.hasActivity) {
        activeDays++;
        totalSets += activity.totalSets;
        totalVolume += activity.totalVolume;
      }
    }

    return YearlyActivityData(
      year: year,
      activityMap: activityMap,
      activeDaysCount: activeDays,
      totalSets: totalSets,
      totalVolume: totalVolume,
    );
  }
}

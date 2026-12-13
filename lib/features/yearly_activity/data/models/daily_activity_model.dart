import '../../domain/entities/daily_activity.dart';

/// Data model representing daily workout activity derived from database records.
class DailyActivityModel extends DailyActivity {
  const DailyActivityModel({
    required super.date,
    super.workoutCount,
    super.totalExercises,
    super.totalSets,
    super.totalVolume,
    super.intensity,
  });

  /// Factory helper to calculate activity intensity based on volume, sets, and exercises.
  static int calculateIntensity({
    required int totalExercises,
    required int totalSets,
    required double totalVolume,
  }) {
    if (totalExercises == 0 && totalSets == 0 && totalVolume == 0) {
      return 0; // Level 0: No activity
    }

    if (totalVolume > 6000 || totalSets >= 12) {
      return 4; // Level 4: Very high activity
    } else if (totalVolume > 3000 || totalSets >= 7) {
      return 3; // Level 3: High activity
    } else if (totalVolume > 1000 || totalSets >= 3) {
      return 2; // Level 2: Moderate activity
    } else {
      return 1; // Level 1: Low activity
    }
  }

  factory DailyActivityModel.fromRawData({
    required DateTime date,
    required int workoutCount,
    required int totalExercises,
    required int totalSets,
    required double totalVolume,
  }) {
    return DailyActivityModel(
      date: date,
      workoutCount: workoutCount,
      totalExercises: totalExercises,
      totalSets: totalSets,
      totalVolume: totalVolume,
      intensity: calculateIntensity(
        totalExercises: totalExercises,
        totalSets: totalSets,
        totalVolume: totalVolume,
      ),
    );
  }
}

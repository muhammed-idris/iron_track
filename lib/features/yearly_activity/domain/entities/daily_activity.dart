import 'package:flutter/foundation.dart';

/// Domain entity representing workout activity for a single calendar day.
@immutable
class DailyActivity {
  final DateTime date;
  final int workoutCount;
  final int totalExercises;
  final int totalSets;
  final double totalVolume;
  final int intensity; // Level 0 (none) to 4 (very high)

  const DailyActivity({
    required this.date,
    this.workoutCount = 0,
    this.totalExercises = 0,
    this.totalSets = 0,
    this.totalVolume = 0.0,
    this.intensity = 0,
  });

  bool get hasActivity => workoutCount > 0 || totalExercises > 0 || totalSets > 0;

  DailyActivity copyWith({
    DateTime? date,
    int? workoutCount,
    int? totalExercises,
    int? totalSets,
    double? totalVolume,
    int? intensity,
  }) {
    return DailyActivity(
      date: date ?? this.date,
      workoutCount: workoutCount ?? this.workoutCount,
      totalExercises: totalExercises ?? this.totalExercises,
      totalSets: totalSets ?? this.totalSets,
      totalVolume: totalVolume ?? this.totalVolume,
      intensity: intensity ?? this.intensity,
    );
  }
}

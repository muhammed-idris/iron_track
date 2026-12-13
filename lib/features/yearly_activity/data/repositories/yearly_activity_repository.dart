import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import '../../../../features/home/logic/iron_track_helper.dart';
import '../models/daily_activity_model.dart';

/// Repository for querying local workout database and generating yearly activity data.
class YearlyActivityRepository {
  static const String _startedDatesKey = 'started_workout_dates';

  final Future<Database> Function() _getDatabase;

  YearlyActivityRepository({Future<Database> Function()? getDatabase})
      : _getDatabase = getDatabase ?? (() => IronTrackHelper.database);

  /// Records [date] (defaults to today, normalized to YYYY-MM-DD) once per day.
  /// Returns true if newly recorded, false if already marked today.
  static Future<bool> recordWorkoutDay([DateTime? date]) async {
    final prefs = await SharedPreferences.getInstance();
    final dates = (prefs.getStringList(_startedDatesKey) ?? const []).toSet();
    final key = formatDateKey(normalizeDate(date ?? DateTime.now()));
    if (!dates.add(key)) return false;
    await prefs.setStringList(_startedDatesKey, dates.toList());
    return true;
  }

  /// Cache for year data to prevent redundant database queries.
  final Map<int, Map<DateTime, DailyActivityModel>> _yearCache = {};

  /// Normalizes a [DateTime] to calendar date (00:00:00).
  static DateTime normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Format date as YYYY-MM-DD string for comparison.
  static String formatDateKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parse YYYY-MM-DD string into a normalized [DateTime].
  static DateTime? parseDateKey(String text) {
    try {
      final parts = text.trim().split('-');
      if (parts.length < 3) return null;
      final year = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final day = int.parse(parts[2].split(' ').first);
      return DateTime(year, month, day);
    } catch (_) {
      return null;
    }
  }

  /// Retrieves yearly activity map for the given [year].
  Future<Map<DateTime, DailyActivityModel>> getYearlyActivity(int year) async {
    if (_yearCache.containsKey(year)) {
      return _yearCache[year]!;
    }

    final db = await _getDatabase();
    final prefs = await SharedPreferences.getInstance();
    final startedDates =
        (prefs.getStringList(_startedDatesKey) ?? const []).toSet();

    // Query all exercises with valid non-empty date
    final rows = await db.query(
      'iron_track',
      where: "date IS NOT NULL AND date != ''",
    );

    final Map<String, List<Map<String, dynamic>>> groupedByDate = {};
    final Set<String> titlesByDate = {};

    for (final row in rows) {
      final rawDate = row['date'] as String?;
      if (rawDate == null || rawDate.trim().isEmpty) continue;

      final parsed = parseDateKey(rawDate);
      if (parsed == null || parsed.year != year) continue;

      final key = formatDateKey(parsed);
      groupedByDate.putIfAbsent(key, () => []).add(row);

      final title = row['workoutTitle'] as String?;
      if (title != null && title.trim().isNotEmpty) {
        titlesByDate.add('$key|$title');
      }
    }

    final Map<DateTime, DailyActivityModel> yearlyMap = {};
    final firstDay = DateTime(year, 1, 1);
    final lastDay = DateTime(year, 12, 31);

    for (var date = firstDay;
        date.isBefore(lastDay) || date.isAtSameMomentAs(lastDay);
        date = date.add(const Duration(days: 1))) {
      final normalized = normalizeDate(date);
      final dateKey = formatDateKey(normalized);

      final exercises = groupedByDate[dateKey] ?? [];

      int totalExercises = exercises.length;
      int totalSets = 0;
      double totalVolume = 0.0;

      for (final ex in exercises) {
        final sets = (ex['sets'] as num?)?.toInt() ?? 0;
        final reps = (ex['reps'] as num?)?.toInt() ?? 0;
        final weight = (ex['weight'] as num?)?.toDouble() ?? 0.0;

        totalSets += sets;
        totalVolume += (sets + reps) * weight;
      }

      final int workoutCount =
          (exercises.isNotEmpty || startedDates.contains(dateKey)) ? 1 : 0;
      final baseIntensity = DailyActivityModel.calculateIntensity(
        totalExercises: totalExercises,
        totalSets: totalSets,
        totalVolume: totalVolume,
      );

      yearlyMap[normalized] = DailyActivityModel(
        date: normalized,
        workoutCount: workoutCount,
        totalExercises: totalExercises,
        totalSets: totalSets,
        totalVolume: totalVolume,
        intensity: workoutCount > 0 && baseIntensity == 0 ? 1 : baseIntensity,
      );
    }

    _yearCache[year] = yearlyMap;
    return yearlyMap;
  }

  /// Clears in-memory cache when database records change.
  void clearCache() {
    _yearCache.clear();
  }
}

import 'package:material_ui/material_ui.dart';
import '../../data/repositories/yearly_activity_repository.dart';
import '../../domain/usecases/get_yearly_activity.dart';

/// State controller for managing yearly activity graph data and user interactions.
class YearlyActivityController extends ChangeNotifier {
  final GetYearlyActivity _getYearlyActivity;

  YearlyActivityController({GetYearlyActivity? getYearlyActivity})
      : _getYearlyActivity = getYearlyActivity ??
            GetYearlyActivity(YearlyActivityRepository());

  int _selectedYear = DateTime.now().year;
  bool _isLoading = true;
  bool _isExpanded = false;
  YearlyActivityData? _data;

  int get selectedYear => _selectedYear;
  bool get isLoading => _isLoading;
  bool get isExpanded => _isExpanded;
  YearlyActivityData? get data => _data;

  int get activeDaysCount => _data?.activeDaysCount ?? 0;
  int get currentYear => DateTime.now().year;
  bool get canNavigateNext => _selectedYear < currentYear;

  /// Toggles card expand / collapse state.
  void toggleExpand() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  /// Sets expand state explicitly.
  void setExpanded(bool expanded) {
    if (_isExpanded == expanded) return;
    _isExpanded = expanded;
    notifyListeners();
  }

  /// Loads activity data for current [_selectedYear].
  Future<void> loadYear(int year) async {
    if (year > currentYear) return;

    _selectedYear = year;
    _isLoading = true;
    notifyListeners();

    _data = await _getYearlyActivity.execute(year);
    _isLoading = false;
    notifyListeners();
  }

  /// Navigates to previous year.
  Future<void> previousYear() async {
    await loadYear(_selectedYear - 1);
  }

  /// Navigates to next year if not exceeding current year.
  Future<void> nextYear() async {
    if (canNavigateNext) {
      await loadYear(_selectedYear + 1);
    }
  }

  /// Refresh database data when workouts update.
  Future<void> refresh() async {
    _getYearlyActivity.repository.clearCache();
    _data = await _getYearlyActivity.execute(_selectedYear);
    notifyListeners();
  }
}

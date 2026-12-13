import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String themeModePreferenceKey = 'theme_mode';

/// State controller for managing app theme mode (Light / Dark / System) and persistence.
class ThemeController extends ChangeNotifier {
  ThemeController({
    required ThemeMode initialMode,
    SharedPreferences? prefs,
  })  : _themeMode = initialMode,
        _prefs = prefs ?? _cachedPrefs;

  static SharedPreferences? _cachedPrefs;

  ThemeMode _themeMode;
  SharedPreferences? _prefs;
  Future<void>? _persistFuture;
  ThemeMode? _pendingPersistMode;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  /// Returns true if the currently effective brightness is dark, safely
  /// resolving [ThemeMode.system] both inside `build` and inside callbacks.
  bool isDarkModeActive([BuildContext? context, bool listen = true]) {
    if (_themeMode != ThemeMode.system) {
      return _themeMode == ThemeMode.dark;
    }

    if (context != null && listen) {
      final mediaBrightness = MediaQuery.maybePlatformBrightnessOf(context);
      if (mediaBrightness != null) {
        return mediaBrightness == Brightness.dark;
      }
    }

    final platformBrightness = context != null
        ? (View.maybeOf(context)?.platformDispatcher.platformBrightness ??
            WidgetsBinding.instance.platformDispatcher.platformBrightness)
        : WidgetsBinding.instance.platformDispatcher.platformBrightness;

    return platformBrightness == Brightness.dark;
  }

  /// Toggles theme mode between Light and Dark based on the actual visible brightness.
  Future<void> toggle([BuildContext? context]) {
    final currentIsDark = isDarkModeActive(context, false);
    return setThemeMode(currentIsDark ? ThemeMode.light : ThemeMode.dark);
  }

  /// Explicitly sets [ThemeMode] and schedules non-blocking, serialized persistence.
  Future<void> setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return Future<void>.value();
    _themeMode = mode;
    notifyListeners();
    return _schedulePersist(mode);
  }

  Future<void> _schedulePersist(ThemeMode mode) {
    _pendingPersistMode = mode;
    return _persistFuture ??= _drainPersistQueue();
  }

  Future<void> _drainPersistQueue() async {
    try {
      while (_pendingPersistMode != null) {
        final modeToSave = _pendingPersistMode!;
        _pendingPersistMode = null;
        final prefs = _prefs ??=
            _cachedPrefs ??= await SharedPreferences.getInstance();
        await prefs.setInt(themeModePreferenceKey, modeToSave.index);
      }
    } catch (_) {
      // Safe fallback if persistence encounters platform errors.
    } finally {
      _persistFuture = null;
      if (_pendingPersistMode != null) {
        unawaited(_drainPersistQueue());
      }
    }
  }

  static Future<ThemeMode> loadInitialMode() async {
    try {
      final prefs = _cachedPrefs ??= await SharedPreferences.getInstance();
      final savedIndex = prefs.getInt(themeModePreferenceKey);
      if (savedIndex != null &&
          savedIndex >= 0 &&
          savedIndex < ThemeMode.values.length) {
        return ThemeMode.values[savedIndex];
      }
    } catch (_) {}
    return ThemeMode.dark;
  }
}

/// Inherited widget scope for accessing [ThemeController].
class ThemeControllerScope extends InheritedNotifier<ThemeController> {
  const ThemeControllerScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  /// Subscribes [context] to [ThemeController] updates (use in `build`).
  static ThemeController watch(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<ThemeControllerScope>();
    final controller = scope?.notifier;
    if (controller == null) {
      throw FlutterError(
        'ThemeControllerScope.watch() called with a context that does not '
        'contain a ThemeControllerScope.',
      );
    }
    return controller;
  }

  /// Reads [ThemeController] without subscribing [context] to rebuilds
  /// (use in callbacks such as `onTap` / `onChanged`).
  static ThemeController read(BuildContext context) {
    final scope =
        context.getInheritedWidgetOfExactType<ThemeControllerScope>();
    final controller = scope?.notifier;
    if (controller == null) {
      throw FlutterError(
        'ThemeControllerScope.read() called with a context that does not '
        'contain a ThemeControllerScope.',
      );
    }
    return controller;
  }

  /// Backwards-compatible accessor delegating to [watch] or [read].
  static ThemeController of(BuildContext context, {bool listen = true}) =>
      listen ? watch(context) : read(context);
}

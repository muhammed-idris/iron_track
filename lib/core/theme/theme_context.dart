import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:iron_track/core/constants/app_theme_extension.dart';
import 'package:iron_track/core/theme/theme_controller.dart';
import 'app_text_styles.dart';

/// Extension on [BuildContext] to access theme, typography, and controller instances cleanly.
extension ThemeContext on BuildContext {
  /// Access current [GlassTheme] extension tokens with automatic interpolation support.
  GlassTheme get glass =>
      Theme.of(this).extension<GlassTheme>() ?? GlassTheme.dark;

  /// Whether current animated [ThemeData] brightness is dark.
  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;


  bool get isDarkModeTarget =>
      ThemeControllerScope.watch(this).isDarkModeActive(this);

  /// Access cached [AppTextStyles] bound to current [glass] theme.
  AppTextStyles get text => AppTextStyles.of(glass);

  /// Access current [ColorScheme].
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Non-listening [ThemeController] lookup for callbacks/actions.
  ThemeController get readThemeController => ThemeControllerScope.read(this);

  /// Listening [ThemeController] lookup for widgets that react to mode changes.
  ThemeController get watchThemeController => ThemeControllerScope.watch(this);

  /// Access [ThemeController] from scope (backwards-compatible).
  ThemeController themeController({bool listen = true}) =>
      ThemeControllerScope.of(this, listen: listen);

  /// Toggles between light and dark mode without subscribing this context to rebuilds.
  void toggleTheme() => unawaited(ThemeControllerScope.read(this).toggle(this));
}

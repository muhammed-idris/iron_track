import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iron_track/core/constants/app_theme_extension.dart';
import 'package:iron_track/core/constants/colors_manager.dart';

/// Centralized typography design system bound to [GlassTheme].
///
/// Uses pre-built singletons for steady-state dark/light themes and a
/// per-frame cache with lazy style fields during theme interpolation to
/// avoid redundant allocations on every animation frame.
class AppTextStyles {
  AppTextStyles._(this.glass);

  /// Returns a cached [AppTextStyles] instance for [glass].
  factory AppTextStyles(GlassTheme glass) => of(glass);

  /// Fast-path lookup returning zero-allocation singletons for static themes
  /// and a shared per-frame instance while [AnimatedTheme] is lerping.
  static AppTextStyles of(GlassTheme glass) {
    if (identical(glass, GlassTheme.dark)) return _dark;
    if (identical(glass, GlassTheme.light)) return _light;
    if (identical(_lastInterpolatedGlass, glass) && _lastInterpolated != null) {
      return _lastInterpolated!;
    }
    final created = AppTextStyles._(glass);
    _lastInterpolatedGlass = glass;
    _lastInterpolated = created;
    return created;
  }

  static final AppTextStyles _dark = AppTextStyles._(GlassTheme.dark);
  static final AppTextStyles _light = AppTextStyles._(GlassTheme.light);
  static GlassTheme? _lastInterpolatedGlass;
  static AppTextStyles? _lastInterpolated;

  final GlassTheme glass;

  // Cached static base font styles to eliminate font family lookup overhead during animation frames.
  static final TextStyle _baseDisplay = GoogleFonts.anton(
    fontSize: 53,
    fontWeight: FontWeight.normal,
    color: AppColor.primary,
  );

  static final TextStyle _baseAppBar = GoogleFonts.plusJakartaSans(
    fontSize: 19,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle _baseAppBarTitle = GoogleFonts.bebasNeue(
    fontSize: 27,
    fontWeight: FontWeight.w600,
    letterSpacing: 2,
  );

  static final TextStyle _baseHeadline1 = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle _baseHeadline2 = GoogleFonts.plusJakartaSans(
    fontSize: 11,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle _baseSubtitle = GoogleFonts.plusJakartaSans(
    fontSize: 10,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle _baseBody = GoogleFonts.plusJakartaSans(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static final TextStyle _baseBodySmall = GoogleFonts.plusJakartaSans(
    fontSize: 10,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle _baseNumbers = GoogleFonts.plusJakartaSans(
    fontSize: 21,
    fontWeight: FontWeight.w600,
    height: 1.1,
    letterSpacing: -0.5,
  );

  static final TextStyle _baseOverline = GoogleFonts.plusJakartaSans(
    fontSize: 8,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.2,
  );

  static final TextStyle _baseButtonSmall = GoogleFonts.plusJakartaSans(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: AppColor.white,
  );

  static final TextStyle _baseSuccess = GoogleFonts.plusJakartaSans(
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle _baseBadge = GoogleFonts.plusJakartaSans(
    fontSize: 9,
    fontWeight: FontWeight.w600,
    color: GridColor.red50,
    letterSpacing: 0.5,
  );

  /// Large display text for hero sections & splash screens (Anton).
  TextStyle get display => _baseDisplay;

  /// Standard app bar title text style (Plus Jakarta Sans).
  late final TextStyle appBar = _baseAppBar.copyWith(color: glass.textPrimary);

  /// Stylized, uppercase title style for prominent titles (Bebas Neue).
  late final TextStyle appBarTitle =
      _baseAppBarTitle.copyWith(color: glass.textPrimary);

  /// Primary headline text style (Plus Jakarta Sans).
  late final TextStyle headline1 =
      _baseHeadline1.copyWith(color: glass.textPrimary);

  /// Secondary headline / section title text style.
  late final TextStyle headline2 =
      _baseHeadline2.copyWith(color: glass.textPrimary);

  /// Subtitle style for muted secondary metadata.
  late final TextStyle subtitle =
      _baseSubtitle.copyWith(color: glass.textMuted);

  /// Default body text style.
  late final TextStyle body = _baseBody.copyWith(color: glass.textPrimary);

  /// Compact body text style.
  late final TextStyle bodySmall =
      _baseBodySmall.copyWith(color: glass.textPrimary);

  /// Prominent numeric displays (stats, calories, reps).
  late final TextStyle numbers =
      _baseNumbers.copyWith(color: glass.textPrimary);

  /// Overline uppercase label style.
  late final TextStyle overline =
      _baseOverline.copyWith(color: glass.textPrimary);

  /// Button label style for smaller action buttons.
  TextStyle get buttonSmall => _baseButtonSmall;

  /// Text style for success statuses and positive indicators.
  late final TextStyle success =
      _baseSuccess.copyWith(color: glass.successColor);

  /// Badge tag text style.
  TextStyle get badge => _baseBadge;
}

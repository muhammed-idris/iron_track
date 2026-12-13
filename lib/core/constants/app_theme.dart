import 'package:cupertino_ui/cupertino_ui.dart'
    show
        CupertinoPageTransitionsBuilder,
        CupertinoTextThemeData,
        NoDefaultCupertinoThemeData;
import 'package:iron_track/core/constants/colors_manager.dart';
import 'package:iron_track/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'app_theme_extension.dart';

/// Material 3 & Cupertino-adaptive ThemeData configuration for Light and Dark modes.
class AppTheme {
  AppTheme._();

  static const PageTransitionsTheme _pageTransitionsTheme =
      PageTransitionsTheme(
    builders: {
      TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
      TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
    },
  );

  static final ThemeData lightTheme = _buildTheme(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColor.primary,
      onPrimary: AppColor.white,
      primaryContainer: GlassColors.glassPrimary2,
      onPrimaryContainer: GridColor.red900,
      secondary: AppColor.accent,
      onSecondary: AppColor.white,
      surface: GridColor.white800,
      onSurface: AppColor.black,
      surfaceContainerLowest: AppColor.white,
      surfaceContainerLow: GridColor.white950,
      surfaceContainer: GridColor.white900,
      surfaceContainerHigh: GridColor.white850,
      surfaceContainerHighest: GridColor.white750,
      onSurfaceVariant: AppColor.grey700,
      outline: AppColor.grey600,
      outlineVariant: AppColor.grey400,
      error: AppColor.danger,
      onError: AppColor.white,
      shadow: AppColor.grey,
    ),
    glass: GlassTheme.light,
    appBarForeground: AppColor.black,
    dividerColor: AppColor.grey400,
    cardColor: AppColor.white,
    navUnselectedColor: AppColor.grey700,
  );

  static final ThemeData darkTheme = _buildTheme(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColor.primary,
      onPrimary: AppColor.white,
      primaryContainer: GridColor.red900,
      onPrimaryContainer: GridColor.red50,
      secondary: AppColor.accent,
      onSecondary: AppColor.white,
      surface: GridColor.grey950,
      onSurface: AppColor.white,
      surfaceContainerLowest: GridColor.grey950,
      surfaceContainerLow: GridColor.grey925,
      surfaceContainer: GridColor.grey890,
      surfaceContainerHigh: GridColor.grey860,
      surfaceContainerHighest: GridColor.grey840,
      onSurfaceVariant: AppColor.grey400,
      outline: AppColor.grey600,
      outlineVariant: GridColor.grey800,
      error: AppColor.danger,
      onError: AppColor.white,
      shadow: AppColor.black,
    ),
    glass: GlassTheme.dark,
    appBarForeground: AppColor.white,
    dividerColor: GridColor.grey800,
    cardColor: AppColor.black,
    navUnselectedColor: AppColor.grey800,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required GlassTheme glass,
    required Color appBarForeground,
    required Color dividerColor,
    required Color cardColor,
    required Color navUnselectedColor,
  }) {
    final textStyles = AppTextStyles.of(glass);

    final textTheme = TextTheme(
      displayLarge: textStyles.display,
      headlineMedium: textStyles.appBarTitle,
      titleLarge: textStyles.appBar,
      titleMedium: textStyles.headline1,
      titleSmall: textStyles.headline2,
      bodyLarge: textStyles.headline1,
      bodyMedium: textStyles.body,
      bodySmall: textStyles.bodySmall,
      labelLarge: textStyles.buttonSmall.copyWith(color: glass.textPrimary),
      labelMedium: textStyles.subtitle,
      labelSmall: textStyles.overline,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      scaffoldBackgroundColor: glass.backGround,
      colorScheme: colorScheme,
      textTheme: textTheme,
      pageTransitionsTheme: _pageTransitionsTheme,
      splashFactory: InkRipple.splashFactory,
      cupertinoOverrideTheme: NoDefaultCupertinoThemeData(
        brightness: brightness,
        primaryColor: AppColor.primary,
        primaryContrastingColor: AppColor.white,
        scaffoldBackgroundColor: glass.backGround,
        barBackgroundColor: glass.appBarColor,
        textTheme: CupertinoTextThemeData(
          primaryColor: AppColor.primary,
          textStyle: textStyles.body,
          actionTextStyle: textStyles.headline1.copyWith(
            color: AppColor.primary,
            fontWeight: FontWeight.w600,
          ),
          navTitleTextStyle: textStyles.appBar,
          navLargeTitleTextStyle: textStyles.appBarTitle,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: appBarForeground,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: glass.dialogBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: textStyles.headline1,
        contentTextStyle: textStyles.body.copyWith(color: glass.hintText),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: glass.dialogBackground,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: glass.dialogBackground,
        showDragHandle: true,
        dragHandleColor: glass.mutedBorder,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColor.primary,
          foregroundColor: AppColor.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textStyles.buttonSmall,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: glass.textPrimary,
          side: BorderSide(color: glass.mutedBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textStyles.buttonSmall,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: glass.dialogBackground,
          foregroundColor: glass.textPrimary,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textStyles.buttonSmall,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColor.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: textStyles.bodySmall.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return glass.redButton;
            }
            return Colors.transparent;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColor.white;
            }
            return glass.hintText;
          }),
          side: WidgetStatePropertyAll(BorderSide(color: glass.mutedBorder)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: GlassColors.red300.withValues(alpha: 0.16),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColor.primary, size: 24);
          }
          return IconThemeData(color: navUnselectedColor, size: 24);
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(AppColor.white),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.primary;
          }
          return glass.mutedBorder;
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.primary;
          }
          return Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(AppColor.white),
        side: BorderSide(color: glass.hintText, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColor.primary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: glass.dialogBackground,
        contentTextStyle: textStyles.body,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        fillColor: AppColor.primary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColor.primary,
            width: 2,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: dividerColor,
        thickness: 1,
      ),
      extensions: [glass],
    );
  }
}

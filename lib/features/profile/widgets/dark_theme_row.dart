import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/colors_manager.dart';
import '../../../core/theme/theme_context.dart';

class DarkThemeRow extends StatelessWidget {
  const DarkThemeRow({super.key});

  static const _thumbColor = WidgetStatePropertyAll<Color>(AppColor.white);
  static const _transparentOutline =
      WidgetStatePropertyAll<Color>(Colors.transparent);

  void _onToggle(BuildContext context) {
    HapticFeedback.selectionClick();
    context.toggleTheme();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final isDark = context.isDarkModeTarget;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _onToggle(context),
        child: Row(
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              switchInCurve: const Interval(0.45, 1.0, curve: Curves.easeOutCubic),
              switchOutCurve: const Interval(0.55, 1.0, curve: Curves.easeInCubic),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(
                      begin: 0.72,
                      end: 1.0,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                key: ValueKey(isDark),
                color: glass.hintText,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              'Dark Mode',
              style: context.text.headline1,
            ),
            const Spacer(),
            Switch.adaptive(
              value: isDark,
              onChanged: (_) => _onToggle(context),
              thumbColor: _thumbColor,
              activeTrackColor: AppColor.primary,
              inactiveTrackColor: glass.mutedBorder,
              trackOutlineColor: _transparentOutline,
            ),
          ],
        ),
      ),
    );
  }
}

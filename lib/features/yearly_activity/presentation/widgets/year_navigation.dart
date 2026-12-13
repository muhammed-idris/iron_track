import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:iron_track/core/theme/theme_context.dart';

/// Year selector controls (< 2026 >) with disabled state for future years.
class YearNavigationControls extends StatelessWidget {
  const YearNavigationControls({
    super.key,
    required this.selectedYear,
    required this.canNavigateNext,
    required this.onPrevious,
    required this.onNext,
  });

  final int selectedYear;
  final bool canNavigateNext;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _NavButton(
          icon: Icons.chevron_left_rounded,
          enabled: true,
          onTap: () {
            HapticFeedback.selectionClick();
            onPrevious();
          },
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Text(
            '$selectedYear',
            key: ValueKey(selectedYear),
            style: context.text.headline1.copyWith(
              color: glass.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
        _NavButton(
          icon: Icons.chevron_right_rounded,
          enabled: canNavigateNext,
          onTap: canNavigateNext
              ? () {
                  HapticFeedback.selectionClick();
                  onNext();
                }
              : null,
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.enabled,
    this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final color = enabled ? glass.textPrimary : glass.hintText.withValues(alpha: 0.3);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(
          icon,
          size: 20,
          color: color,
        ),
      ),
    );
  }
}

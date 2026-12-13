import 'package:material_ui/material_ui.dart';
import 'package:iron_track/core/theme/theme_context.dart';

/// Lightweight background wrapper driven directly by [MaterialApp]'s built-in
/// [AnimatedTheme] interpolation (avoiding double-animation overhead).
class CustomGlassBackground extends StatelessWidget {
  final Widget child;

  const CustomGlassBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.glass.backGround,
      child: child,
    );
  }
}

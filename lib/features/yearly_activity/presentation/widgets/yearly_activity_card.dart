import 'package:material_ui/material_ui.dart';
import 'package:gap/gap.dart';
import 'package:iron_track/core/constants/colors_manager.dart';
import 'package:iron_track/core/theme/theme_context.dart';
import 'package:iron_track/features/log/widgets/workout_refresh_notifier.dart';
import 'package:iron_track/shared/containers/crystal_container.dart';
import '../controllers/yearly_activity_controller.dart';
import 'yearly_activity_graph.dart';
import 'yearly_activity_header.dart';

/// Top-level Expandable Yearly Activity Widget for Iron Track.
class YearlyActivityCard extends StatefulWidget {
  const YearlyActivityCard({
    super.key,
    this.controller,
  });

  final YearlyActivityController? controller;

  @override
  State<YearlyActivityCard> createState() => _YearlyActivityCardState();
}

class _YearlyActivityCardState extends State<YearlyActivityCard> {
  late final YearlyActivityController _controller;
  bool _isLocalController = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = YearlyActivityController();
      _isLocalController = true;
    }

    _controller.loadYear(_controller.selectedYear);
    workoutRefreshNotifier.addListener(_onWorkoutDataChanged);
  }

  @override
  void dispose() {
    workoutRefreshNotifier.removeListener(_onWorkoutDataChanged);
    if (_isLocalController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onWorkoutDataChanged() {
    _controller.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final data = _controller.data;
        final isExpanded = _controller.isExpanded;
        final isLoading = _controller.isLoading;

        return CustomGlassCard(
          margin: EdgeInsets.zero,
          padding: const EdgeInsets.all(15),
          borderRadius: 20,
          borderGradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: glass.accentSurfaceGradient,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: glass.accentSurfaceGradient,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              YearlyActivityHeader(
                selectedYear: _controller.selectedYear,
                activeDaysCount: _controller.activeDaysCount,
                canNavigateNext: _controller.canNavigateNext,
                isExpanded: isExpanded,
                onPreviousYear: _controller.previousYear,
                onNextYear: _controller.nextYear,
                onToggleExpand: _controller.toggleExpand,
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.fastEaseInToSlowEaseOut,
                alignment: Alignment.topCenter,
                child: isLoading || data == null
                    ? Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Center(
                          child: SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator.adaptive(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColor.primary,
                              ),
                            ),
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Gap(10),
                          YearlyActivityGraph(
                            year: data.year,
                            activityMap: data.activityMap,
                            isExpanded: isExpanded,
                          ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

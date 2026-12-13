import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:iron_track/core/constants/colors_manager.dart';
import 'package:iron_track/core/theme/theme_context.dart';
import 'year_navigation.dart';

class YearlyActivityHeader extends StatelessWidget {
  const YearlyActivityHeader({
    super.key,
    required this.selectedYear,
    required this.activeDaysCount,
    required this.canNavigateNext,
    required this.isExpanded,
    required this.onPreviousYear,
    required this.onNextYear,
    required this.onToggleExpand,
  });

  final int selectedYear;
  final int activeDaysCount;
  final bool canNavigateNext;
  final bool isExpanded;
  final VoidCallback onPreviousYear;
  final VoidCallback onNextYear;
  final VoidCallback onToggleExpand;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final width = MediaQuery.sizeOf(context).width;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColor.primary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppColor.primary.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: const Center(
            child: FaIcon(
              FontAwesomeIcons.calendarCheck,
              size: 16,
              color: AppColor.primary,
            ),
          ),
        ),
        const Gap(10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'Yearly Activity',
                    style: context.text.headline1.copyWith(
                      color: glass.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                   Gap(width * 0.02),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColor.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColor.primary.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      '$activeDaysCount Days',
                      style: context.text.badge.copyWith(
                        color: AppColor.primary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(2),
              Text(
                'One square per day, lit on the days you trained',
                style: context.text.bodySmall.copyWith(
                  color: glass.hintText,

                ),
              ),
            ],
          ),
        ),
        YearNavigationControls(
          selectedYear: selectedYear,
          canNavigateNext: canNavigateNext,
          onPrevious: onPreviousYear,
          onNext: onNextYear,
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/generated/l10n.dart';

/// Hero card containing Nevo's reactive check-in bubble plus Mood, Energy,
/// and expandable Mental Load 1-5 segmented selectors.
class DailyMoodCard extends StatelessWidget {
  const DailyMoodCard({
    super.key,
    required this.mood,
    required this.energy,
    required this.mentalLoad,
    required this.isMentalLoadExpanded,
    required this.onMoodSelected,
    required this.onEnergySelected,
    required this.onMentalLoadSelected,
    required this.onToggleMentalLoad,
  });

  final int? mood;
  final int? energy;
  final int? mentalLoad;
  final bool isMentalLoadExpanded;
  final ValueChanged<int> onMoodSelected;
  final ValueChanged<int> onEnergySelected;
  final ValueChanged<int> onMentalLoadSelected;
  final VoidCallback onToggleMentalLoad;

  String _resolveBubbleMessage(S s) {
    final isHeavyDay =
        (mentalLoad != null && mentalLoad! >= 4) &&
        (energy != null && energy! <= 2);
    if (isHeavyDay) {
      return s.homeMoodBubbleHeavyDay;
    }
    if (mood != null || energy != null || mentalLoad != null) {
      return s.homeMoodBubbleLogged;
    }
    return s.homeMoodBubbleDefault;
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    const scaleOptions = [1, 2, 3, 4, 5];

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NevoMascotBubble(
            message: _resolveBubbleMessage(s),
            mascotSize: 88,
          ),
          16.h.ph,
          NvioSegmentedSelector<int>(
            title: s.homeMoodLabel,
            legend: s.homeMoodLegend,
            options: scaleOptions,
            selectedValue: mood,
            labelBuilder: (v) => '$v',
            onSelected: onMoodSelected,
          ),
          16.h.ph,
          NvioSegmentedSelector<int>(
            title: s.homeEnergyLabel,
            legend: s.homeEnergyLegend,
            options: scaleOptions,
            selectedValue: energy,
            labelBuilder: (v) => '$v',
            onSelected: onEnergySelected,
          ),
          14.h.ph,
          BouncyTap(
            onTap: onToggleMentalLoad,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Row(
                children: [
                  AnimatedRotation(
                    turns: isMentalLoadExpanded ? 0.25 : 0.0,
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: Icon(
                      Icons.play_arrow_rounded,
                      size: 16.sp,
                      color: palette.mutedColor,
                    ),
                  ),
                  6.w.pw,
                  Expanded(
                    child: Text(
                      s.homeMentalLoadToggle,
                      style: AppTextStyles.font13Regular.copyWith(
                        color: palette.mutedColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: isMentalLoadExpanded
                ? Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: NvioSegmentedSelector<int>(
                      title: s.homeMentalLoadLabel,
                      legend: s.homeMentalLoadLegend,
                      options: scaleOptions,
                      selectedValue: mentalLoad,
                      labelBuilder: (v) => '$v',
                      onSelected: onMentalLoadSelected,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

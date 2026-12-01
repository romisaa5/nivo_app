import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/emoji_focus_selector.dart';
import 'package:nivo/generated/l10n.dart';

/// Post-session reflection form capturing breaks, distractions, conditional
/// goal outcome, 1-5 emoji focus rating, optional difficulty, and save action.
class PostSessionReflectionCard extends StatelessWidget {
  const PostSessionReflectionCard({
    super.key,
    required this.hasGoal,
    required this.breaksBucket,
    required this.distractionsBucket,
    required this.goalOutcome,
    required this.focusRating,
    required this.difficultyRating,
    required this.canSave,
    required this.isSaving,
    required this.onBreaksSelected,
    required this.onDistractionsSelected,
    required this.onGoalOutcomeSelected,
    required this.onFocusSelected,
    required this.onDifficultyToggled,
    required this.onSaveTap,
  });

  final bool hasGoal;
  final BreaksBucket breaksBucket;
  final DistractionsBucket distractionsBucket;
  final GoalOutcome? goalOutcome;
  final int? focusRating;
  final int? difficultyRating;
  final bool canSave;
  final bool isSaving;
  final ValueChanged<BreaksBucket> onBreaksSelected;
  final ValueChanged<DistractionsBucket> onDistractionsSelected;
  final ValueChanged<GoalOutcome> onGoalOutcomeSelected;
  final ValueChanged<int> onFocusSelected;
  final ValueChanged<int> onDifficultyToggled;
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.focusReflectionTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          16.h.ph,
          NvioSegmentedSelector<BreaksBucket>(
            title: s.focusBreaksLabel,
            options: BreaksBucket.values,
            selectedValue: breaksBucket,
            labelBuilder: (b) => b.label(s),
            onSelected: onBreaksSelected,
          ),
          16.h.ph,
          NvioSegmentedSelector<DistractionsBucket>(
            title: s.focusDistractionsLabel,
            options: DistractionsBucket.values,
            selectedValue: distractionsBucket,
            labelBuilder: (d) => d.label(s),
            onSelected: onDistractionsSelected,
          ),
          if (hasGoal) ...[
            16.h.ph,
            NvioSegmentedSelector<GoalOutcome>(
              title: s.focusGoalOutcomeLabel,
              options: GoalOutcome.values,
              selectedValue: goalOutcome,
              labelBuilder: (o) => o.label(s),
              onSelected: onGoalOutcomeSelected,
            ),
          ],
          16.h.ph,
          EmojiFocusSelector(
            selectedRating: focusRating,
            onSelected: onFocusSelected,
          ),
          16.h.ph,
          NvioSegmentedSelector<int>(
            title: s.focusDifficultyLabel,
            options: const [1, 2, 3, 4, 5],
            selectedValue: difficultyRating,
            labelBuilder: (v) => '$v',
            onSelected: onDifficultyToggled,
          ),
          22.h.ph,
          Opacity(
            opacity: canSave ? 1.0 : 0.45,
            child: BouncyTap(
              onTap: (canSave && !isSaving) ? onSaveTap : null,
              child: Container(
                height: 50.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.accentPrimary,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: isSaving
                    ? SizedBox(
                        width: 22.w,
                        height: 22.w,
                        child: CircularProgressIndicator(
                          color: palette.onAccent,
                          strokeWidth: 2.2,
                        ),
                      )
                    : Text(
                        s.focusSaveButton,
                        style: AppTextStyles.font16Bold.copyWith(
                          color: palette.onAccent,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

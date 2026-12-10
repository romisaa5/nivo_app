import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Compact footer card providing quick access to starting a focus session,
/// viewing session history, and viewing personal mood analytics.
class StudySessionsShortcutCard extends StatelessWidget {
  const StudySessionsShortcutCard({
    super.key,
    required this.onStartSession,
    required this.onHistoryTap,
    required this.onAnalyticsTap,
  });

  final VoidCallback onStartSession;
  final VoidCallback onHistoryTap;
  final VoidCallback onAnalyticsTap;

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
            s.plannerStudyCardTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          6.h.ph,
          Text(
            s.plannerStudyCardNote,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
              height: 1.45,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          Row(
            children: [
              Expanded(
                flex: 4,
                child: BouncyTap(
                  onTap: onStartSession,
                  child: Container(
                    height: 40.h,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: palette.accentPrimary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      s.plannerStartSessionButton,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font12Bold.copyWith(
                        color: palette.onAccent,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
              ),
              8.w.pw,
              Expanded(
                flex: 3,
                child: _SecondaryButton(
                  label: s.plannerHistoryButton,
                  onTap: onHistoryTap,
                ),
              ),
              8.w.pw,
              Expanded(
                flex: 3,
                child: _SecondaryButton(
                  label: s.plannerAnalyticsButton,
                  onTap: onAnalyticsTap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        height: 40.h,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: palette.elevatedSurface,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(color: palette.elevatedBorder, width: 1.w),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.font12SemiBold.copyWith(
            color: palette.bodyColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ),
    );
  }
}

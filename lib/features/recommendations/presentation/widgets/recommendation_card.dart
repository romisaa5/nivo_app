import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/data/models/rich_recommendation_model.dart';
import 'package:nivo/features/recommendations/presentation/widgets/rec_why_box.dart';
import 'package:nivo/generated/l10n.dart';

/// Airy categorized recommendation card with colored directional start accent,
/// expandable [RecWhyBox], and animated dismiss reactions.
class RecommendationCard extends StatefulWidget {
  const RecommendationCard({
    super.key,
    required this.item,
    required this.matchPercent,
    required this.onReact,
  });

  final RichRecommendationModel item;
  final int matchPercent;
  final ValueChanged<RecInteractionType> onReact;

  @override
  State<RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<RecommendationCard> {
  bool _isDismissing = false;

  Color _categoryColor(NvioPalette palette) => switch (widget.item.category) {
        RecCategory.personalAction => palette.warningColor,
        RecCategory.studyMethod => palette.accentLight,
        RecCategory.educationalContent => palette.successColor,
        RecCategory.growthArea => palette.infoColor,
      };

  Future<void> _handleAction(RecInteractionType action) async {
    if (_isDismissing) return;
    HapticFeedback.lightImpact();

    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      widget.onReact(action);
      return;
    }

    setState(() => _isDismissing = true);
    await Future<void>.delayed(const Duration(milliseconds: 220));
    if (!mounted) return;
    widget.onReact(action);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    final accentColor = _categoryColor(palette);
    final item = widget.item;

    final primaryAction = item.category.prefersHeartAction
        ? RecInteractionType.liked
        : RecInteractionType.done;
    final primaryIcon = item.category.prefersHeartAction
        ? Icons.favorite_border_rounded
        : Icons.check_circle_outline_rounded;

    final dur =
        disableAnim ? Duration.zero : const Duration(milliseconds: 220);

    return AnimatedSize(
      duration: dur,
      curve: Curves.easeOutCubic,
      alignment: AlignmentDirectional.topCenter,
      child: _isDismissing
          ? const SizedBox(width: double.infinity, height: 0)
          : AnimatedOpacity(
              duration: dur,
              opacity: _isDismissing ? 0.0 : 1.0,
              child: NvioCard(
                padding: EdgeInsets.all(14.w),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        width: 4.w,
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                      ),
                      12.w.pw,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 38.w,
                                  height: 38.w,
                                  decoration: BoxDecoration(
                                    color: accentColor.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(11.r),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    size: 19.sp,
                                    color: accentColor,
                                  ),
                                ),
                                10.w.pw,
                                Expanded(
                                  child: Text(
                                    item.title(isAr),
                                    style: AppTextStyles.font16Bold.copyWith(
                                      fontSize: 15.sp,
                                      color: palette.titleColor,
                                      letterSpacing: isRtl ? 0 : null,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            10.h.ph,
                            Wrap(
                              spacing: 6.w,
                              runSpacing: 6.h,
                              children: [
                                NvioChip(
                                  label: item.category.label(s),
                                  variant: NvioChipVariant.experimental,
                                ),
                                NvioChip(
                                  label: item.format.label(s),
                                  variant: NvioChipVariant.neutral,
                                ),
                                NvioChip(
                                  label: s.recsDurationMinuteLabel(
                                    item.durationMinutes,
                                  ),
                                  variant: NvioChipVariant.neutral,
                                ),
                                NvioChip(
                                  label: item.level.label(s),
                                  variant: NvioChipVariant.neutral,
                                ),
                                NvioChip(
                                  label: s.recsMatchBadge(widget.matchPercent),
                                  variant: NvioChipVariant.ok,
                                ),
                              ],
                            ),
                            10.h.ph,
                            Text(
                              item.description(isAr),
                              style: AppTextStyles.font13Regular.copyWith(
                                color: palette.bodyColor,
                                height: 1.5,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                            if (item.evidence.isNotEmpty) ...[
                              10.h.ph,
                              RecWhyBox(evidence: item.evidence),
                            ],
                            12.h.ph,
                            Wrap(
                              spacing: 8.w,
                              runSpacing: 8.h,
                              children: [
                                _ReactionPill(
                                  label: primaryAction.label(s),
                                  icon: primaryIcon,
                                  color: palette.accentPrimary,
                                  textColor: palette.onAccent,
                                  isFilled: true,
                                  onTap: () => _handleAction(primaryAction),
                                ),
                                _ReactionPill(
                                  label: s.recsActionSave,
                                  icon: Icons.bookmark_border_rounded,
                                  color: palette.elevatedSurface,
                                  textColor: palette.titleColor,
                                  borderColor: palette.elevatedBorder,
                                  onTap: () =>
                                      _handleAction(RecInteractionType.saved),
                                ),
                                _ReactionPill(
                                  label: s.recsActionSkip,
                                  icon: Icons.close_rounded,
                                  color: palette.elevatedSurface,
                                  textColor: palette.mutedColor,
                                  borderColor: palette.elevatedBorder,
                                  onTap: () =>
                                      _handleAction(RecInteractionType.skipped),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

class _ReactionPill extends StatelessWidget {
  const _ReactionPill({
    required this.label,
    required this.icon,
    required this.color,
    required this.textColor,
    this.borderColor,
    this.isFilled = false,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final bool isFilled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100.r),
          border: isFilled || borderColor == null
              ? null
              : Border.all(color: borderColor!, width: 1.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15.sp, color: textColor),
            5.w.pw,
            Text(
              label,
              style: AppTextStyles.font12SemiBold.copyWith(
                fontWeight: isFilled ? FontWeight.w700 : FontWeight.w600,
                color: textColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/recommendations/data/models/rich_recommendation_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Soft dashed expandable explanation box ("ليه اتقترح عليك؟") listing 1-3
/// local matching reasons with source chips.
class RecWhyBox extends StatefulWidget {
  const RecWhyBox({
    super.key,
    required this.evidence,
  });

  final List<RecEvidenceItem> evidence;

  @override
  State<RecWhyBox> createState() => _RecWhyBoxState();
}

class _RecWhyBoxState extends State<RecWhyBox> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final items = widget.evidence.take(3).toList();

    return NvioCard(
      style: NvioCardStyle.dashed,
      borderRadius: 14.r,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BouncyTap(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Row(
              children: [
                Icon(
                  Icons.help_outline_rounded,
                  size: 15.sp,
                  color: palette.accentLight,
                ),
                6.w.pw,
                Expanded(
                  child: Text(
                    s.recsWhyBoxTitle,
                    style: AppTextStyles.font12Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _isExpanded ? 0.5 : 0.0,
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 220),
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18.sp,
                    color: palette.mutedColor,
                  ),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: _isExpanded
                ? Padding(
                    padding: EdgeInsetsDirectional.only(top: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < items.length; i++) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  '• ${items[i].text(isAr)}',
                                  style: AppTextStyles.font12Regular.copyWith(
                                    color: palette.bodyColor,
                                    height: 1.45,
                                    letterSpacing: isRtl ? 0 : null,
                                  ),
                                ),
                              ),
                              6.w.pw,
                              NvioChip(
                                label: items[i].source(isAr),
                                variant: NvioChipVariant.neutral,
                                fontSize: 10.sp,
                              ),
                            ],
                          ),
                          if (i < items.length - 1) 6.h.ph,
                        ],
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

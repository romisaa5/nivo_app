import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Language selector card featuring a sliding segmented pill (`العربية (AR)`
/// | `English (EN)`) with spring overshoot and live RTL/LTR updates.
class LanguageSelectorCard extends StatelessWidget {
  const LanguageSelectorCard({
    super.key,
    required this.currentLocale,
    required this.onLocaleSelected,
  });

  final Locale currentLocale;
  final ValueChanged<Locale> onLocaleSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isArabic = currentLocale.languageCode == 'ar';
    final activeIndex = isArabic ? 0 : 1;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: palette.infoSoftFill,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.language_rounded,
                  size: 20.sp,
                  color: palette.infoColor,
                ),
              ),
              12.w.pw,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.profileLanguageTitle,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    2.h.ph,
                    Text(
                      s.profileLanguageSubtitle,
                      style: AppTextStyles.font12Regular.copyWith(
                        color: palette.mutedColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.h.ph,
          Container(
            height: 44.h,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(color: palette.elevatedBorder, width: 1.w),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final slotWidth = constraints.maxWidth / 2;

                return Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 340),
                      curve: Curves.easeOutBack,
                      start: activeIndex * slotWidth,
                      top: 0,
                      bottom: 0,
                      width: slotWidth,
                      child: Container(
                        decoration: BoxDecoration(
                          color: palette.accentPrimary,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _LanguageOption(
                            label: s.profileLangArabic,
                            isSelected: isArabic,
                            onTap: () {
                              if (isArabic) return;
                              HapticFeedback.lightImpact();
                              onLocaleSelected(const Locale('ar'));
                            },
                          ),
                        ),
                        Expanded(
                          child: _LanguageOption(
                            label: s.profileLangEnglish,
                            isSelected: !isArabic,
                            onTap: () {
                              if (!isArabic) return;
                              HapticFeedback.lightImpact();
                              onLocaleSelected(const Locale('en'));
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: AnimatedScale(
          scale: isSelected ? 1.04 : 0.96,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          child: Text(
            label,
            style: AppTextStyles.font13Regular.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? palette.onAccent : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/generated/l10n.dart';

/// 5 correlation factor rows (`Energy`, `Stress`, `Sleep`, `Distractions`,
/// `Breaks`) with animated correlation strength bars and `r = ...` badge.
class CorrelationFactorsCard extends StatelessWidget {
  const CorrelationFactorsCard({
    super.key,
    required this.factors,
  });

  final List<CorrelationFactorStat> factors;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.analyticsFactorsTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          for (int i = 0; i < factors.length; i++) ...[
            _FactorBarRow(
              item: factors[i],
              index: i,
              disableAnimations: disableAnimations,
            ),
            if (i < factors.length - 1) 12.h.ph,
          ],
        ],
      ),
    );
  }
}

class _FactorBarRow extends StatelessWidget {
  const _FactorBarRow({
    required this.item,
    required this.index,
    required this.disableAnimations,
  });

  final CorrelationFactorStat item;
  final int index;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final isPositive = item.rValue >= 0;
    final strength = item.rValue.abs().clamp(0.0, 1.0);
    final color = isPositive ? palette.successColor : palette.warningColor;
    final sign = isPositive ? '+' : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                item.name(isAr),
                style: AppTextStyles.font13Regular.copyWith(
                  fontWeight: FontWeight.w600,
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                'r = $sign${item.rValue.toStringAsFixed(2)}',
                style: AppTextStyles.font12Bold.copyWith(color: color),
              ),
            ),
          ],
        ),
        6.h.ph,
        Container(
          height: 8.h,
          decoration: BoxDecoration(
            color: palette.elevatedSurface,
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: disableAnimations ? strength : 0.0,
              end: strength,
            ),
            duration: disableAnimations
                ? Duration.zero
                : Duration(milliseconds: 420 + (index * 60)),
            curve: Curves.easeOutCubic,
            builder: (context, val, _) => Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: val.clamp(0.05, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                ),
              ),
            ),
          ),
        ),
        4.h.ph,
        Text(
          item.note(isAr),
          style: AppTextStyles.font12Regular.copyWith(
            fontSize: 11.sp,
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}

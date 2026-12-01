import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';

/// Reusable 0.5-step labeled range slider with a live pill value badge.
class LabeledRangeSlider extends StatelessWidget {
  const LabeledRangeSlider({
    super.key,
    required this.label,
    required this.value,
    required this.valueBadge,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final double value;
  final String valueBadge;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.font14SemiBold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            8.w.pw,
            NvioChip(
              label: valueBadge,
              variant: NvioChipVariant.experimental,
            ),
          ],
        ),
        4.h.ph,
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: palette.accentPrimary,
            inactiveTrackColor: palette.elevatedBorder,
            thumbColor: palette.accentLight,
            overlayColor: palette.accentSoftFill,
            trackHeight: 5.h,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 9.r),
          ),
          child: Slider(
            value: value.clamp(0.0, max),
            min: 0.0,
            max: max,
            divisions: (max * 2).round(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

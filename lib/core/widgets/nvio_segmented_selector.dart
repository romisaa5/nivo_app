import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';

/// Reusable 1-to-N segmented selector with animated color, border, and a crisp
/// pop-bounce on selection.
class NvioSegmentedSelector<T> extends StatelessWidget {
  const NvioSegmentedSelector({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.labelBuilder,
    required this.onSelected,
    this.title,
    this.legend,
  });

  final List<T> options;
  final T? selectedValue;
  final String Function(T) labelBuilder;
  final ValueChanged<T> onSelected;
  final String? title;
  final String? legend;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) ...[
          Text(
            title!,
            textAlign: TextAlign.start,
            style: AppTextStyles.font14SemiBold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          8.h.ph,
        ],
        Row(
          children: [
            for (int i = 0; i < options.length; i++) ...[
              Expanded(
                child: _SegmentTile(
                  label: labelBuilder(options[i]),
                  isSelected: options[i] == selectedValue,
                  disableAnimations: disableAnimations,
                  onTap: () => onSelected(options[i]),
                ),
              ),
              if (i < options.length - 1) 8.w.pw,
            ],
          ],
        ),
        if (legend != null) ...[
          6.h.ph,
          Text(
            legend!,
            textAlign: TextAlign.start,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ],
    );
  }
}

class _SegmentTile extends StatefulWidget {
  const _SegmentTile({
    required this.label,
    required this.isSelected,
    required this.disableAnimations,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  State<_SegmentTile> createState() => _SegmentTileState();
}

class _SegmentTileState extends State<_SegmentTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _popController;

  @override
  void initState() {
    super.initState();
    _popController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
  }

  @override
  void didUpdateWidget(covariant _SegmentTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected &&
        !oldWidget.isSelected &&
        !widget.disableAnimations) {
      _popController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _popController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final duration = widget.disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return BouncyTap(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _popController,
        builder: (context, child) {
          final t = _popController.value;
          final popScale = (t > 0 && t < 1 && !widget.disableAnimations)
              ? 1.0 + (0.07 * (1.0 - (2 * t - 1).abs()))
              : (widget.isSelected ? 1.03 : 1.0);
          return Transform.scale(scale: popScale, child: child);
        },
        child: AnimatedContainer(
          duration: duration,
          curve: Curves.easeOutCubic,
          height: 44.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.isSelected
                ? palette.accentPrimary
                : palette.elevatedSurface,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: widget.isSelected
                  ? palette.accentLight
                  : palette.elevatedBorder,
              width: widget.isSelected ? 1.3.w : 1.w,
            ),
          ),
          child: Text(
            widget.label,
            style: AppTextStyles.font14Bold.copyWith(
              color: widget.isSelected ? palette.onAccent : palette.bodyColor,
            ),
          ),
        ),
      ),
    );
  }
}

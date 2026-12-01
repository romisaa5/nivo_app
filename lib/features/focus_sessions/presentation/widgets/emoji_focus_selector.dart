import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/generated/l10n.dart';

/// 1-to-5 focus rating picker with animated emojis (`😫 😕 😐 🙂 🔥`),
/// elastic pop-bounce on selection, and subtle glow border.
class EmojiFocusSelector extends StatelessWidget {
  const EmojiFocusSelector({
    super.key,
    required this.selectedRating,
    required this.onSelected,
  });

  final int? selectedRating;
  final ValueChanged<int> onSelected;

  static const List<({int value, String emoji})> _options = [
    (value: 1, emoji: '😫'),
    (value: 2, emoji: '😕'),
    (value: 3, emoji: '😐'),
    (value: 4, emoji: '🙂'),
    (value: 5, emoji: '🔥'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.focusRatingLabel,
          style: AppTextStyles.font14SemiBold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        10.h.ph,
        Row(
          children: [
            for (int i = 0; i < _options.length; i++) ...[
              Expanded(
                child: _EmojiTile(
                  emoji: _options[i].emoji,
                  value: _options[i].value,
                  isSelected: selectedRating == _options[i].value,
                  disableAnimations: disableAnimations,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onSelected(_options[i].value);
                  },
                ),
              ),
              if (i < _options.length - 1) 8.w.pw,
            ],
          ],
        ),
      ],
    );
  }
}

class _EmojiTile extends StatefulWidget {
  const _EmojiTile({
    required this.emoji,
    required this.value,
    required this.isSelected,
    required this.disableAnimations,
    required this.onTap,
  });

  final String emoji;
  final int value;
  final bool isSelected;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  State<_EmojiTile> createState() => _EmojiTileState();
}

class _EmojiTileState extends State<_EmojiTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
  }

  @override
  void didUpdateWidget(covariant _EmojiTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected &&
        !oldWidget.isSelected &&
        !widget.disableAnimations) {
      _bounceController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final duration = widget.disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? palette.accentSoftFill
              : palette.elevatedSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color:
                widget.isSelected ? palette.accentLight : palette.elevatedBorder,
            width: widget.isSelected ? 1.5.w : 1.w,
          ),
          boxShadow: widget.isSelected
              ? [
                  BoxShadow(
                    color: palette.accentLight.withValues(alpha: 0.25),
                    blurRadius: 12.r,
                    offset: Offset(0, 2.h),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _bounceController,
              builder: (context, child) {
                if (widget.disableAnimations) {
                  return Transform.scale(
                    scale: widget.isSelected ? 1.1 : 1.0,
                    child: child,
                  );
                }
                final t = _bounceController.value;
                late final double scale;
                if (t > 0 && t < 1) {
                  if (t < 0.28) {
                    final p = Curves.easeOut.transform(t / 0.28);
                    scale = 1.0 + (0.28 * p);
                  } else {
                    final p = Curves.elasticOut.transform((t - 0.28) / 0.72);
                    scale = 1.28 - (0.18 * p);
                  }
                } else {
                  scale = widget.isSelected ? 1.1 : 1.0;
                }
                return Transform.scale(scale: scale, child: child);
              },
              child: Text(
                widget.emoji,
                style: TextStyle(fontSize: 22.sp),
              ),
            ),
            4.h.ph,
            Text(
              '${widget.value}',
              style: AppTextStyles.font12Bold.copyWith(
                color: widget.isSelected
                    ? palette.accentLight
                    : palette.mutedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

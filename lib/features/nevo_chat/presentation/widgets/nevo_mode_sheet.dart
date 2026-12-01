import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';
import 'package:nivo/generated/l10n.dart';

/// Calm bottom sheet for choosing Nevo's conversation mode.
class NevoModeSheet extends StatelessWidget {
  const NevoModeSheet({
    super.key,
    required this.currentMode,
    required this.onSelect,
  });

  final NevoChatMode currentMode;
  final ValueChanged<NevoChatMode> onSelect;

  static Future<void> show(
    BuildContext context, {
    required NevoChatMode currentMode,
    required ValueChanged<NevoChatMode> onSelect,
  }) {
    final palette = NvioPalette.of(context);
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardBackground,
      barrierColor: palette.sheetBackdrop,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (sheetContext) => NevoModeSheet(
        currentMode: currentMode,
        onSelect: (mode) {
          Navigator.of(sheetContext).pop();
          onSelect(mode);
        },
      ),
    );
  }

  IconData _iconFor(NevoChatMode mode) {
    switch (mode) {
      case NevoChatMode.auto:
        return Icons.auto_awesome_rounded;
      case NevoChatMode.listen:
        return Icons.hearing_rounded;
      case NevoChatMode.reflect:
        return Icons.psychology_alt_rounded;
      case NevoChatMode.guide:
        return Icons.explore_outlined;
      case NevoChatMode.organize:
        return Icons.view_agenda_outlined;
      case NevoChatMode.resources:
        return Icons.menu_book_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20.w,
          12.h,
          20.w,
          16.h + bottomInset,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 38.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: palette.sheetHandle,
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
            ),
            16.h.ph,
            Text(
              s.nevoModeSheetTitle,
              style: AppTextStyles.font18Bold.copyWith(
                color: palette.titleColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            14.h.ph,
            for (int i = 0; i < NevoChatMode.values.length; i++) ...[
              _ModeOptionTile(
                mode: NevoChatMode.values[i],
                icon: _iconFor(NevoChatMode.values[i]),
                label: NevoChatMode.values[i].label(s),
                isSelected: NevoChatMode.values[i] == currentMode,
                isRtl: isRtl,
                order: i,
                disableAnimations: disableAnimations,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onSelect(NevoChatMode.values[i]);
                },
              ),
              if (i < NevoChatMode.values.length - 1) 8.h.ph,
            ],
          ],
        ),
      ),
    );
  }
}

class _ModeOptionTile extends StatelessWidget {
  const _ModeOptionTile({
    required this.mode,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.isRtl,
    required this.order,
    required this.disableAnimations,
    required this.onTap,
  });

  final NevoChatMode mode;
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isRtl;
  final int order;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    final tile = BouncyTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
        decoration: BoxDecoration(
          color: isSelected ? palette.accentSoftFill : palette.elevatedSurface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? palette.accentBorder : palette.elevatedBorder,
            width: 1.w,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: isSelected ? palette.accentLight : palette.mutedColor,
            ),
            12.w.pw,
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.font14SemiBold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                size: 20.sp,
                color: palette.accentLight,
              ),
          ],
        ),
      ),
    );

    if (disableAnimations) return tile;
    return tile
        .animate(delay: Duration(milliseconds: 35 * order))
        .fadeIn(duration: 220.ms)
        .slideY(begin: 0.10, end: 0, duration: 280.ms, curve: Curves.easeOutBack);
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/data/models/library_resource_model.dart';
import 'package:nivo/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

/// Airy saved resource card with metadata chips, clickable LTR URL pill,
/// animated status cycler chip, and delete button.
class LibraryResourceCard extends StatelessWidget {
  const LibraryResourceCard({
    super.key,
    required this.item,
    required this.onCycleStatus,
    required this.onDelete,
    this.onTagTap,
  });

  final LibraryResourceModel item;
  final VoidCallback onCycleStatus;
  final VoidCallback onDelete;
  final ValueChanged<String>? onTagTap;

  Future<void> _openUrl(BuildContext context, String rawUrl) async {
    final s = S.of(context);
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      AppSnackBar.showInfo(context, s.libraryLinkLaunchError);
      return;
    }
    try {
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        AppSnackBar.showInfo(context, s.libraryLinkLaunchError);
      }
    } catch (_) {
      if (context.mounted) {
        AppSnackBar.showInfo(context, s.libraryLinkLaunchError);
      }
    }
  }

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
            item.title,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          8.h.ph,
          Wrap(
            spacing: 6.w,
            runSpacing: 6.h,
            children: [
              NvioChip(
                label: item.type.label(s),
                icon: item.type.icon,
                variant: NvioChipVariant.experimental,
              ),
              if (item.areaId != null)
                NvioChip(
                  label: item.areaId!.title(s),
                  variant: NvioChipVariant.neutral,
                ),
              if (item.isSample)
                NvioChip(
                  label: s.librarySampleChip,
                  variant: NvioChipVariant.neutral,
                ),
            ],
          ),
          if (item.tags.isNotEmpty) ...[
            10.h.ph,
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                for (final tag in item.tags)
                  GestureDetector(
                    onTap: onTagTap == null ? null : () => onTagTap!(tag),
                    child: Text(
                      '#$tag',
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: palette.accentLight,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          if (item.note != null && item.note!.isNotEmpty) ...[
            8.h.ph,
            Text(
              item.note!,
              style: AppTextStyles.font13Regular.copyWith(
                color: palette.mutedColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ],
          if (item.url != null && item.url!.isNotEmpty) ...[
            10.h.ph,
            BouncyTap(
              onTap: () => _openUrl(context, item.url!),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: palette.elevatedSurface,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: palette.elevatedBorder, width: 1.w),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.link_rounded,
                      size: 15.sp,
                      color: palette.accentLight,
                    ),
                    6.w.pw,
                    Expanded(
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          item.url!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.font12Regular.copyWith(
                            color: palette.accentLight,
                            decoration: TextDecoration.underline,
                            decorationColor: palette.accentLight,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          14.h.ph,
          Row(
            children: [
              BouncyTap(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onCycleStatus();
                },
                child: AnimatedSwitcher(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutBack,
                  transitionBuilder: (child, anim) => ScaleTransition(
                    scale: anim,
                    child: FadeTransition(opacity: anim, child: child),
                  ),
                  child: NvioChip(
                    key: ValueKey<ResourceStatus>(item.status),
                    label: item.status.label(s),
                    icon: item.status.icon,
                    variant: item.status.chipVariant,
                  ),
                ),
              ),
              const Spacer(),
              BouncyTap(
                onTap: () {
                  HapticFeedback.lightImpact();
                  onDelete();
                },
                child: Padding(
                  padding: EdgeInsets.all(6.w),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 19.sp,
                    color: palette.mutedColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

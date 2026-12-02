import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Draggable modal bottom sheet to toggle active Life Areas and star up to
/// 2 priorities with elastic star bounce and calm cap feedback.
class ManageAreasBottomSheet extends StatefulWidget {
  const ManageAreasBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    final cubit = context.read<GrowthCubit>();
    final palette = NvioPalette.of(context);

    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardBackground,
      barrierColor: palette.sheetBackdrop,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: const ManageAreasBottomSheet(),
      ),
    );
  }

  @override
  State<ManageAreasBottomSheet> createState() => _ManageAreasBottomSheetState();
}

class _ManageAreasBottomSheetState extends State<ManageAreasBottomSheet> {
  bool _showCapBanner = false;

  void _handleStarTap(LifeAreaId id, S s) {
    final addedOrRemoved = context.read<GrowthCubit>().togglePriority(id);
    HapticFeedback.lightImpact();

    if (!addedOrRemoved) {
      setState(() => _showCapBanner = true);
      AppSnackBar.showInfo(context, s.growthPriorityLimitSnackbar);
    } else if (_showCapBanner) {
      setState(() => _showCapBanner = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      minChildSize: 0.55,
      maxChildSize: 0.92,
      builder: (context, scrollController) {
        return BlocBuilder<GrowthCubit, GrowthState>(
          builder: (context, state) {
            final cubit = context.read<GrowthCubit>();
            final spiEnabled = state.activeAreas.contains(LifeAreaId.spi);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                12.h.ph,
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: palette.sheetHandle,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                ),
                14.h.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.growthManageSheetTitle,
                              style: AppTextStyles.font18Bold.copyWith(
                                color: palette.titleColor,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                            4.h.ph,
                            Text(
                              s.growthManageSheetSubtitle,
                              style: AppTextStyles.font13Regular.copyWith(
                                color: palette.mutedColor,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                      8.w.pw,
                      BouncyTap(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: palette.accentPrimary,
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            s.growthDoneButton,
                            style: AppTextStyles.font12Bold.copyWith(
                              color: palette.onAccent,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedSize(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  child: _showCapBanner
                      ? Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            20.w,
                            10.h,
                            20.w,
                            0,
                          ),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 9.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.warningSoftFill,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color:
                                    palette.warningColor.withValues(alpha: 0.45),
                                width: 1.w,
                              ),
                            ),
                            child: Text(
                              s.growthPriorityLimitSnackbar,
                              style: AppTextStyles.font12SemiBold.copyWith(
                                color: palette.warningColor,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                12.h.ph,
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsetsDirectional.fromSTEB(
                      20.w,
                      4.h,
                      20.w,
                      20.h + bottomInset,
                    ),
                    itemCount: LifeAreaId.values.length,
                    separatorBuilder: (_, _) => 10.h.ph,
                    itemBuilder: (context, index) {
                      final id = LifeAreaId.values[index];
                      final isActive = state.activeAreas.contains(id);
                      final isPriority = state.priorityAreas.contains(id);

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _AreaManageTile(
                            areaId: id,
                            isActive: isActive,
                            isPriority: isPriority,
                            disableAnimations: disableAnimations,
                            onToggleActive: () {
                              HapticFeedback.selectionClick();
                              cubit.toggleAreaActive(id);
                            },
                            onStarTap: () => _handleStarTap(id, s),
                          ),
                          if (id == LifeAreaId.spi)
                            AnimatedSize(
                              duration: disableAnimations
                                  ? Duration.zero
                                  : const Duration(milliseconds: 260),
                              curve: Curves.easeOutCubic,
                              child: spiEnabled
                                  ? Padding(
                                      padding: EdgeInsetsDirectional.only(
                                        top: 8.h,
                                        start: 6.w,
                                        end: 6.w,
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 9.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: palette.infoSoftFill,
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                        ),
                                        child: Text(
                                          s.growthSpiOptionalNote,
                                          style: AppTextStyles.font12Regular
                                              .copyWith(
                                            color: palette.infoColor,
                                            height: 1.45,
                                            letterSpacing: isRtl ? 0 : null,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _AreaManageTile extends StatelessWidget {
  const _AreaManageTile({
    required this.areaId,
    required this.isActive,
    required this.isPriority,
    required this.disableAnimations,
    required this.onToggleActive,
    required this.onStarTap,
  });

  final LifeAreaId areaId;
  final bool isActive;
  final bool isPriority;
  final bool disableAnimations;
  final VoidCallback onToggleActive;
  final VoidCallback onStarTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AnimatedContainer(
      duration: disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 220),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isActive ? palette.elevatedSurface : palette.scaffoldBackground,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isPriority
              ? palette.accentBorder
              : (isActive ? palette.elevatedBorder : palette.cardBorder),
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onToggleActive,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isActive
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 22.sp,
                  color: isActive ? palette.accentLight : palette.mutedColor,
                ),
                10.w.pw,
              ],
            ),
          ),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onToggleActive,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    areaId.title(s),
                    style: AppTextStyles.font14Bold.copyWith(
                      color: isActive ? palette.titleColor : palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                  3.h.ph,
                  Text(
                    areaId.description(s),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.font12Regular.copyWith(
                      color: palette.mutedColor,
                      height: 1.4,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          10.w.pw,
          _PriorityStarButton(
            isPriority: isPriority,
            disableAnimations: disableAnimations,
            onTap: onStarTap,
          ),
        ],
      ),
    );
  }
}

class _PriorityStarButton extends StatefulWidget {
  const _PriorityStarButton({
    required this.isPriority,
    required this.disableAnimations,
    required this.onTap,
  });

  final bool isPriority;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  State<_PriorityStarButton> createState() => _PriorityStarButtonState();
}

class _PriorityStarButtonState extends State<_PriorityStarButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _starController;
  late final Animation<double> _starScale;

  @override
  void initState() {
    super.initState();
    _starController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _starScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.3)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 55,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.3, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 45,
      ),
    ]).animate(_starController);
  }

  @override
  void didUpdateWidget(covariant _PriorityStarButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPriority != oldWidget.isPriority && !widget.disableAnimations) {
      _starController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _starController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return BouncyTap(
      onTap: () {
        if (!widget.disableAnimations) {
          _starController.forward(from: 0);
        }
        widget.onTap();
      },
      child: Container(
        width: 38.w,
        height: 38.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.isPriority
              ? palette.accentSoftFill
              : palette.cardBackground,
          shape: BoxShape.circle,
          border: Border.all(
            color:
                widget.isPriority ? palette.accentBorder : palette.cardBorder,
            width: 1.w,
          ),
        ),
        child: ScaleTransition(
          scale: _starScale,
          child: Icon(
            widget.isPriority ? Icons.star_rounded : Icons.star_border_rounded,
            size: 21.sp,
            color:
                widget.isPriority ? palette.warningColor : palette.mutedColor,
          ),
        ),
      ),
    );
  }
}

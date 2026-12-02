import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Interactive task tile with elastic check-pop, animated strikethrough,
/// opacity fade on completion, concise metadata line, and delete button.
class PlanTaskTile extends StatefulWidget {
  const PlanTaskTile({
    super.key,
    required this.item,
    required this.onToggleDone,
    required this.onDelete,
    this.showDate = false,
  });

  final PlannerItemModel item;
  final VoidCallback onToggleDone;
  final VoidCallback onDelete;
  final bool showDate;

  @override
  State<PlanTaskTile> createState() => _PlanTaskTileState();
}

class _PlanTaskTileState extends State<PlanTaskTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _checkPopController;
  late final Animation<double> _checkScale;

  @override
  void initState() {
    super.initState();
    _checkPopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _checkScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.28)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 55,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.28, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 45,
      ),
    ]).animate(_checkPopController);
  }

  @override
  void didUpdateWidget(covariant PlanTaskTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item.isDone &&
        !oldWidget.item.isDone &&
        !MediaQuery.disableAnimationsOf(context)) {
      _checkPopController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _checkPopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final locale = Localizations.localeOf(context).languageCode;
    final item = widget.item;

    final segments = <String>[
      item.areaId?.title(s) ?? s.plannerTaskPersonal,
      s.homeDurationMinutes(item.durationMinutes),
    ];
    if (widget.showDate) {
      segments.add(DateFormat('EEE, d MMM', locale).format(item.scheduledDate));
    }
    if (item.startTime != null && item.endTime != null) {
      segments.add(
        '${item.startTime!.format(context)}–${item.endTime!.format(context)}',
      );
    } else if (item.startTime != null) {
      segments.add(item.startTime!.format(context));
    }
    if (item.dueLabel != null && item.dueLabel!.isNotEmpty) {
      segments.add(s.plannerTaskDuePrefix(item.dueLabel!));
    }
    if (item.isImportant) {
      segments.add(s.plannerTaskImportant);
    }

    final duration =
        disableAnimations ? Duration.zero : const Duration(milliseconds: 240);

    return AnimatedOpacity(
      duration: duration,
      opacity: item.isDone ? 0.65 : 1.0,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: palette.cardBackground,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: item.isOverdue && !item.isDone
                ? palette.warningColor.withValues(alpha: 0.45)
                : palette.cardBorder,
            width: 1.w,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              button: true,
              label:
                  item.isDone ? s.plannerTaskDoneLabel : s.plannerTaskCheckHint,
              child: BouncyTap(
                onTap: () {
                  HapticFeedback.lightImpact();
                  if (!disableAnimations) {
                    _checkPopController.forward(from: 0);
                  }
                  widget.onToggleDone();
                },
                child: Padding(
                  padding: EdgeInsetsDirectional.only(top: 2.h, end: 10.w),
                  child: ScaleTransition(
                    scale: _checkScale,
                    child: AnimatedContainer(
                      duration: duration,
                      width: 24.w,
                      height: 24.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: item.isDone
                            ? palette.successColor
                            : palette.elevatedSurface,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: item.isDone
                              ? palette.successColor
                              : palette.elevatedBorder,
                          width: 1.3.w,
                        ),
                      ),
                      child: AnimatedSwitcher(
                        duration: duration,
                        child: item.isDone
                            ? Icon(
                                Icons.check_rounded,
                                key: const ValueKey('done_icon'),
                                size: 16.sp,
                                color: palette.onAccent,
                              )
                            : const SizedBox.shrink(
                                key: ValueKey('undone_icon'),
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: duration,
                    style: AppTextStyles.font14SemiBold.copyWith(
                      color:
                          item.isDone ? palette.mutedColor : palette.titleColor,
                      decoration: item.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                    child: Text(item.title),
                  ),
                  5.h.ph,
                  Wrap(
                    spacing: 6.w,
                    runSpacing: 4.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        segments.join(' · '),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: palette.mutedColor,
                          height: 1.4,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                      if (item.isOverdue && !item.isDone)
                        Text(
                          '· ${s.plannerTaskOverdue}',
                          style: AppTextStyles.font12SemiBold.copyWith(
                            color: palette.warningColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            4.w.pw,
            Tooltip(
              message: s.plannerTaskRemoveTooltip,
              child: BouncyTap(
                onTap: () {
                  HapticFeedback.lightImpact();
                  widget.onDelete();
                },
                child: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 18.sp,
                    color: palette.mutedColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

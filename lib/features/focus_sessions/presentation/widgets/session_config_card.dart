import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/generated/l10n.dart';

/// Card configuring optional session goal, task type, and duration (25-90m).
class SessionConfigCard extends StatelessWidget {
  const SessionConfigCard({
    super.key,
    required this.goalController,
    required this.selectedTaskType,
    required this.selectedDuration,
    required this.onGoalChanged,
    required this.onTaskTypeSelected,
    required this.onDurationSelected,
  });

  final TextEditingController goalController;
  final FocusTaskType selectedTaskType;
  final int selectedDuration;
  final ValueChanged<String> onGoalChanged;
  final ValueChanged<FocusTaskType> onTaskTypeSelected;
  final ValueChanged<int> onDurationSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    OutlineInputBorder buildBorder(Color color, {double width = 1.0}) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: color, width: width.w),
      );
    }

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.focusConfigSectionTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          Text(
            s.focusGoalLabel,
            style: AppTextStyles.font14SemiBold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          8.h.ph,
          TextFormField(
            controller: goalController,
            maxLength: 120,
            onChanged: onGoalChanged,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            cursorColor: palette.accentLight,
            style: AppTextStyles.font14Medium.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: palette.elevatedSurface,
              hintText: s.focusGoalHint,
              hintStyle: AppTextStyles.font14Regular.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
              counterStyle: AppTextStyles.font12Regular.copyWith(
                color: palette.mutedColor,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 14.h,
              ),
              enabledBorder: buildBorder(palette.elevatedBorder),
              focusedBorder: buildBorder(palette.accentLight, width: 1.4),
            ),
          ),
          14.h.ph,
          NvioSegmentedSelector<FocusTaskType>(
            title: s.focusTaskTypeLabel,
            options: FocusTaskType.values,
            selectedValue: selectedTaskType,
            labelBuilder: (t) => t.label(s),
            onSelected: onTaskTypeSelected,
          ),
          16.h.ph,
          NvioSegmentedSelector<int>(
            title: s.focusDurationLabel,
            options: const [25, 45, 60, 90],
            selectedValue: selectedDuration,
            labelBuilder: (m) => s.focusMinutesShort(m),
            onSelected: onDurationSelected,
          ),
        ],
      ),
    );
  }
}

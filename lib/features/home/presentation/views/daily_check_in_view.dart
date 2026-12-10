import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_state.dart';
import 'package:nivo/features/home/presentation/widgets/focus_level_selector_section.dart';
import 'package:nivo/features/home/presentation/widgets/labeled_range_slider.dart';
import 'package:nivo/generated/l10n.dart';

enum _CheckInField { sleep, stress, focus }

/// Interactive Daily Check-in screen updating Nevo's experimental estimate.
class DailyCheckInView extends StatefulWidget {
  const DailyCheckInView({super.key});

  @override
  State<DailyCheckInView> createState() => _DailyCheckInViewState();
}

class _DailyCheckInViewState extends State<DailyCheckInView> {
  late double _sleepHours;
  late double _plannedStudyHours;
  late double _phoneHours;
  late int _stressLevel;
  late int _focusLevel;
  _CheckInField? _lastChanged;

  @override
  void initState() {
    super.initState();
    final state = context.read<HomeUiCubit>().state;
    final existing = state.checkIn;
    _sleepHours = existing?.sleepHours ?? 7.0;
    _plannedStudyHours = existing?.plannedStudyHours ?? 4.0;
    _phoneHours = existing?.phoneHoursYesterday ?? 3.5;
    _stressLevel = existing?.stressLevel ?? 2;
    _focusLevel = existing?.focusLevel ?? state.focusLevel;
  }

  String _resolveBubbleMessage(S s) {
    if (_lastChanged == _CheckInField.focus) {
      if (_focusLevel <= 2) return s.checkInBubbleLowFocus;
      if (_focusLevel >= 4) return s.checkInBubbleHighFocus;
    }
    if (_sleepHours < 5) return s.checkInBubbleLowSleep;
    if (_stressLevel >= 4) return s.checkInBubbleHighStress;
    if (_focusLevel <= 2) return s.checkInBubbleLowFocus;
    if (_focusLevel >= 4) return s.checkInBubbleHighFocus;
    if (_stressLevel <= 2) return s.checkInBubbleLowStress;
    return s.checkInBubbleDefault;
  }

  String _formatHours(double value) =>
      value == value.roundToDouble() ? '${value.toInt()}' : value.toStringAsFixed(1);

  Future<void> _submit() async {
    final result = await context.read<HomeUiCubit>().submitDailyCheckIn(
          sleepHours: _sleepHours,
          plannedStudyHours: _plannedStudyHours,
          phoneHoursYesterday: _phoneHours,
          stressLevel: _stressLevel,
          focusLevel: _focusLevel,
        );
    if (!mounted) return;
    final s = S.of(context);
    result.when(
      success: (_) {
        Navigator.of(context).pop();
        AppSnackBar.showSuccess(context, s.checkInUpdatedSnackbar);
      },
      failure: (err) {
        AppSnackBar.showError(context, err.message);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      backgroundColor: palette.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: NvioCard(
                style: NvioCardStyle.heroGradient,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      s.checkInTitle,
                      style: AppTextStyles.font20Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    4.h.ph,
                    Text(
                      s.checkInSubtitle,
                      style: AppTextStyles.font13Regular.copyWith(
                        color: palette.mutedColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    16.h.ph,
                    NevoMascotBubble(
                      message: _resolveBubbleMessage(s),
                      mascotSize: 80,
                    ),
                    18.h.ph,
                    LabeledRangeSlider(
                      label: s.checkInSleepQuestion,
                      value: _sleepHours,
                      valueBadge: s.checkInHoursUnit(_formatHours(_sleepHours)),
                      max: 12,
                      onChanged: (v) => setState(() {
                        _sleepHours = v;
                        _lastChanged = _CheckInField.sleep;
                      }),
                    ),
                    10.h.ph,
                    LabeledRangeSlider(
                      label: s.checkInStudyQuestion,
                      value: _plannedStudyHours,
                      valueBadge:
                          s.checkInHoursUnit(_formatHours(_plannedStudyHours)),
                      max: 12,
                      onChanged: (v) => setState(() => _plannedStudyHours = v),
                    ),
                    10.h.ph,
                    LabeledRangeSlider(
                      label: s.checkInPhoneQuestion,
                      value: _phoneHours,
                      valueBadge: s.checkInHoursUnit(_formatHours(_phoneHours)),
                      max: 14,
                      onChanged: (v) => setState(() => _phoneHours = v),
                    ),
                    12.h.ph,
                    NvioSegmentedSelector<int>(
                      title: s.checkInStressQuestion,
                      options: const [1, 2, 3, 4, 5],
                      selectedValue: _stressLevel,
                      labelBuilder: (v) => '$v',
                      onSelected: (v) => setState(() {
                        _stressLevel = v;
                        _lastChanged = _CheckInField.stress;
                      }),
                    ),
                    14.h.ph,
                    FocusLevelSelectorSection(
                      focusLevel: _focusLevel,
                      onFocusSelected: (v) => setState(() {
                        _focusLevel = v;
                        _lastChanged = _CheckInField.focus;
                      }),
                    ),
                    22.h.ph,
                    BlocBuilder<HomeUiCubit, HomeUiState>(
                      buildWhen: (prev, curr) =>
                          prev.isSubmittingCheckIn != curr.isSubmittingCheckIn,
                      builder: (context, cubitState) {
                        final isLoading = cubitState.isSubmittingCheckIn;
                        return BouncyTap(
                          onTap: isLoading ? null : _submit,
                          child: Container(
                            height: 48.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isLoading
                                  ? palette.accentPrimary.withValues(alpha: 0.7)
                                  : palette.accentPrimary,
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: isLoading
                                ? SizedBox(
                                    width: 22.w,
                                    height: 22.w,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.4.w,
                                      color: palette.onAccent,
                                    ),
                                  )
                                : Text(
                                    s.checkInCalculateButton,
                                    style: AppTextStyles.font14Bold.copyWith(
                                      color: palette.onAccent,
                                      letterSpacing: isRtl ? 0 : null,
                                    ),
                                  ),
                          ),
                        );
                      },
                    ),
                    10.h.ph,
                    BouncyTap(
                      onTap: () => Navigator.of(context).pop(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        child: Text(
                          s.checkInBackButton,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.font14Medium.copyWith(
                            color: palette.mutedColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/generated/l10n.dart';

/// Card capturing the user's pre-session state: stress, energy, phone
/// location, caffeine intake, and hunger status.
class PreSessionStateCard extends StatelessWidget {
  const PreSessionStateCard({
    super.key,
    required this.stressLevel,
    required this.energyLevel,
    required this.phoneLocation,
    required this.caffeineStatus,
    required this.hungerStatus,
    required this.onStressSelected,
    required this.onEnergySelected,
    required this.onPhoneSelected,
    required this.onCaffeineSelected,
    required this.onHungerSelected,
  });

  final int stressLevel;
  final int energyLevel;
  final PhoneLocation phoneLocation;
  final CaffeineStatus caffeineStatus;
  final HungerStatus hungerStatus;
  final ValueChanged<int> onStressSelected;
  final ValueChanged<int> onEnergySelected;
  final ValueChanged<PhoneLocation> onPhoneSelected;
  final ValueChanged<CaffeineStatus> onCaffeineSelected;
  final ValueChanged<HungerStatus> onHungerSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    const scale = [1, 2, 3, 4, 5];

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.focusStateSectionTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          NvioSegmentedSelector<int>(
            title: s.focusStressLabel,
            legend: s.focusStressLegend,
            options: scale,
            selectedValue: stressLevel,
            labelBuilder: (v) => '$v',
            onSelected: onStressSelected,
          ),
          16.h.ph,
          NvioSegmentedSelector<int>(
            title: s.focusEnergyLabel,
            legend: s.focusEnergyLegend,
            options: scale,
            selectedValue: energyLevel,
            labelBuilder: (v) => '$v',
            onSelected: onEnergySelected,
          ),
          16.h.ph,
          NvioSegmentedSelector<PhoneLocation>(
            title: s.focusPhoneLabel,
            options: PhoneLocation.values,
            selectedValue: phoneLocation,
            labelBuilder: (v) => v.label(s),
            onSelected: onPhoneSelected,
          ),
          16.h.ph,
          Row(
            children: [
              Expanded(
                child: NvioSegmentedSelector<CaffeineStatus>(
                  title: s.focusCaffeineLabel,
                  options: CaffeineStatus.values,
                  selectedValue: caffeineStatus,
                  labelBuilder: (v) => v.label(s),
                  onSelected: onCaffeineSelected,
                ),
              ),
              12.w.pw,
              Expanded(
                child: NvioSegmentedSelector<HungerStatus>(
                  title: s.focusHungerLabel,
                  options: HungerStatus.values,
                  selectedValue: hungerStatus,
                  labelBuilder: (v) => v.label(s),
                  onSelected: onHungerSelected,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

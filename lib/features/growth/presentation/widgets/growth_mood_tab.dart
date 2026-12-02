import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';
import 'package:nivo/features/growth/presentation/widgets/mood_trend_card.dart';
import 'package:nivo/features/growth/presentation/widgets/personal_reflection_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Tab 2 ("حالتي وتأملاتي") body composing the 7-day animated mood bar chart
/// and locally stored personal reflection composer + history list.
class GrowthMoodTab extends StatelessWidget {
  const GrowthMoodTab({
    super.key,
    required this.state,
    required this.cubit,
  });

  final GrowthState state;
  final GrowthCubit cubit;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StaggeredSpringEntrance(
          index: 0,
          child: MoodTrendCard(entries: state.moodHistory),
        ),
        14.h.ph,
        StaggeredSpringEntrance(
          index: 1,
          child: PersonalReflectionCard(
            notes: state.reflections,
            onSaveNote: (text) {
              cubit.addReflection(text);
              AppSnackBar.showSuccess(context, s.growthReflectionSavedSnackbar);
            },
            onDeleteNote: (id) {
              cubit.deleteReflection(id);
              AppSnackBar.showInfo(context, s.growthReflectionDeletedSnackbar);
            },
          ),
        ),
      ],
    );
  }
}

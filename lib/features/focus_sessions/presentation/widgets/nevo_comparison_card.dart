import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/generated/l10n.dart';

/// Nevo mascot card comparing Today's Estimate with the actual completed
/// session performance. Hidden if the session was abandoned.
class NevoComparisonCard extends StatelessWidget {
  const NevoComparisonCard({
    super.key,
    required this.record,
  });

  final FocusSessionRecord record;

  String _resolveMessage(S s) {
    final actualPct = (record.focusRating ?? 3) * 20;
    final estimate = record.todayEstimateScore;
    if (estimate == null) {
      return actualPct >= 80 ? s.focusComparisonHigh : s.focusComparisonMatched;
    }
    if (actualPct >= estimate + 10) return s.focusComparisonHigh;
    if (actualPct <= estimate - 15) return s.focusComparisonLow;
    return s.focusComparisonMatched;
  }

  @override
  Widget build(BuildContext context) {
    if (record.isAbandoned) return const SizedBox.shrink();
    final s = S.of(context);

    return NvioCard(
      child: NevoMascotBubble(
        message: _resolveMessage(s),
        mascotSize: 78,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Tappable Nevo mascot card cycling through 6 encouraging phrases on tap
/// with a playful hop animation.
class InteractiveNevoCheer extends StatelessWidget {
  const InteractiveNevoCheer({
    super.key,
    required this.cheerIndex,
    required this.onTapNevo,
  });

  final int cheerIndex;
  final ValueChanged<int> onTapNevo;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cheers = [
      s.focusCheer1,
      s.focusCheer2,
      s.focusCheer3,
      s.focusCheer4,
      s.focusCheer5,
      s.focusCheer6,
    ];
    final currentMessage = cheers[cheerIndex % cheers.length];

    return NvioCard(
      child: NevoMascotBubble(
        message: currentMessage,
        mascotSize: 80,
        onMascotTap: () => onTapNevo(cheers.length),
      ),
    );
  }
}

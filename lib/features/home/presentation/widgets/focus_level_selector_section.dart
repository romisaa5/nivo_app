import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/generated/l10n.dart';

/// Modular 1-5 focus level selector with [HapticFeedback.selectionClick] and
/// crisp spring pop-bounce reusing [NvioSegmentedSelector].
class FocusLevelSelectorSection extends StatefulWidget {
  const FocusLevelSelectorSection({
    super.key,
    required this.focusLevel,
    required this.onFocusSelected,
  });

  final int focusLevel;
  final ValueChanged<int> onFocusSelected;

  @override
  State<FocusLevelSelectorSection> createState() =>
      _FocusLevelSelectorSectionState();
}

class _FocusLevelSelectorSectionState extends State<FocusLevelSelectorSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounceController;
  late final Animation<double> _bounceScale;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _bounceScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.03)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.03, end: 1.0)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 55,
      ),
    ]).animate(_bounceController);
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  void _handleSelect(int value) {
    HapticFeedback.selectionClick();
    if (!MediaQuery.disableAnimationsOf(context)) {
      _bounceController.forward(from: 0);
    }
    widget.onFocusSelected(value);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final selector = NvioSegmentedSelector<int>(
      title: s.checkInFocusQuestion,
      options: const [1, 2, 3, 4, 5],
      selectedValue: widget.focusLevel,
      labelBuilder: (v) => '$v',
      onSelected: _handleSelect,
    );

    if (disableAnimations) return selector;
    return ScaleTransition(scale: _bounceScale, child: selector);
  }
}

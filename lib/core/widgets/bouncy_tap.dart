import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

/// Tactile press-scale micro-interaction wrapper.
///
/// Compresses smoothly to `0.94` on press down, fires
/// [HapticFeedback.selectionClick], and springs back with a subtle overshoot
/// (`~1.03 -> 1.0`) on release using [SpringSimulation].
class BouncyTap extends StatefulWidget {
  const BouncyTap({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.94,
    this.enableHaptics = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final bool enableHaptics;

  @override
  State<BouncyTap> createState() => _BouncyTapState();
}

class _BouncyTapState extends State<BouncyTap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const _spring = SpringDescription(
    mass: 1.0,
    stiffness: 460.0,
    damping: 16.0,
  );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      value: 1.0,
      lowerBound: 0.85,
      upperBound: 1.10,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    if (widget.onTap == null) return;
    if (MediaQuery.disableAnimationsOf(context)) return;
    _controller.animateTo(
      widget.pressedScale,
      duration: const Duration(milliseconds: 90),
      curve: Curves.easeOutCubic,
    );
  }

  void _springBack({bool triggerHaptic = false}) {
    if (widget.onTap == null) return;
    if (triggerHaptic && widget.enableHaptics) {
      HapticFeedback.selectionClick();
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1.0;
      return;
    }
    _controller.animateWith(
      SpringSimulation(_spring, _controller.value, 1.0, 2.2),
    );
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: _onTapDown,
      onTapUp: (_) => _springBack(triggerHaptic: true),
      onTapCancel: () => _springBack(triggerHaptic: false),
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: disableAnimations ? 1.0 : _controller.value,
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}

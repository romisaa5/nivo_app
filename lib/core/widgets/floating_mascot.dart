import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';

/// Animated Nevo robot mascot featuring continuous sine-wave idle floating
/// and a squash-and-stretch happy hop on tap or when [reactionKey] changes.
class FloatingMascot extends StatefulWidget {
  const FloatingMascot({
    super.key,
    this.size = 86,
    this.reactionKey,
    this.onTap,
  });

  final double size;
  final Object? reactionKey;
  final VoidCallback? onTap;

  @override
  State<FloatingMascot> createState() => _FloatingMascotState();
}

class _FloatingMascotState extends State<FloatingMascot>
    with TickerProviderStateMixin {
  late final AnimationController _idleController;
  late final AnimationController _hopController;

  @override
  void initState() {
    super.initState();
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _hopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 480),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      _idleController.stop();
      _idleController.value = 0;
    } else if (!_idleController.isAnimating) {
      _idleController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant FloatingMascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.reactionKey != null &&
        widget.reactionKey != oldWidget.reactionKey) {
      _playHop();
    }
  }

  void _playHop() {
    if (MediaQuery.disableAnimationsOf(context)) return;
    _hopController.forward(from: 0);
  }

  void _handleTap() {
    HapticFeedback.lightImpact();
    _playHop();
    widget.onTap?.call();
  }

  @override
  void dispose() {
    _idleController.dispose();
    _hopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final mascotSize = widget.size.w;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: SizedBox(
        width: mascotSize,
        height: mascotSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: mascotSize * 0.92,
              height: mascotSize * 0.92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    palette.mascotGlow,
                    palette.mascotGlow.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
            AnimatedBuilder(
              animation: Listenable.merge([_idleController, _hopController]),
              builder: (context, child) {
                if (disableAnimations) return child!;

                // Continuous -4px to +4px smooth sine wave bob.
                final idleY = math.sin(_idleController.value * 2 * math.pi) * 4.0;

                // Happy hop + squash-and-stretch + playful wiggle.
                final t = _hopController.value;
                final hopActive = t > 0 && t < 1;
                final hopArc = hopActive ? -math.sin(t * math.pi) * 9.0 : 0.0;
                final squashWave = hopActive ? math.sin(t * 2 * math.pi) : 0.0;
                final scaleX = 1.0 - (squashWave * 0.08);
                final scaleY = 1.0 + (squashWave * 0.10);
                final tilt = hopActive
                    ? math.sin(t * 3 * math.pi) * 0.07 * (1.0 - t)
                    : 0.0;

                return Transform.translate(
                  offset: Offset(0, idleY + hopArc),
                  child: Transform.rotate(
                    angle: tilt,
                    child: Transform.scale(
                      scaleX: scaleX,
                      scaleY: scaleY,
                      child: child,
                    ),
                  ),
                );
              },
              child: Image.asset(
                AppImages.nivoMascot,
                width: mascotSize,
                height: mascotSize,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

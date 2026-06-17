import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/colors.dart';

enum PipExpression { idle, reading, thinking, correct, incorrect }

class PipRobotCharacter extends StatelessWidget {
  final PipExpression expression;

  const PipRobotCharacter({
    super.key,
    this.expression = PipExpression.idle,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Pip the AI Story Buddy',
      child: RepaintBoundary(
        child: Center(
          child: SizedBox(
            width: 180,
            height: 220,
            child: _buildAnimatedRobot(context),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedRobot(BuildContext context) {
    final robotBody = Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Positioned(top: 0, child: _buildAntenna()),
        Positioned(top: 45, left: 10, child: _buildEar(left: true)),
        Positioned(top: 45, right: 10, child: _buildEar(left: false)),
        Positioned(top: 25, child: _buildHead()),
        Positioned(
          top: 112,
          child: Container(
            width: 28,
            height: 16,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        Positioned(top: 124, child: _buildBody()),
      ],
    );

    switch (expression) {
      case PipExpression.thinking:
        return robotBody
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .slideY(begin: -0.02, end: 0.02, duration: 800.ms)
            .animate(onPlay: (controller) => controller.repeat())
            .shimmer(duration: 1500.ms, color: Colors.white.withOpacity(0.4));

      case PipExpression.reading:
        return robotBody
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .slideY(begin: -0.04, end: 0.04, duration: 1500.ms, curve: Curves.easeInOut);

      case PipExpression.correct:
        return robotBody
            .animate()
            .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 300.ms)
            .then()
            .scale(begin: const Offset(1.1, 1.1), end: const Offset(1, 1))
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .slideY(begin: 0, end: -0.15, duration: 400.ms, curve: Curves.easeOutQuad)
            .animate()
            .rotate(begin: 0, end: 2 * math.pi, duration: 1000.ms, curve: Curves.elasticOut);

      case PipExpression.incorrect:
        return robotBody
            .animate()
            .shakeX(hz: 6, amount: 10, duration: 600.ms)
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .slideY(begin: -0.01, end: 0.01, duration: 1800.ms);

      case PipExpression.idle:
        return robotBody
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .slideY(begin: -0.05, end: 0.05, duration: 2000.ms, curve: Curves.easeInOut);
    }
  }

  Widget _buildAntenna() {
    Color bulbColor = expression == PipExpression.thinking ? PipColors.orange : (expression == PipExpression.correct ? Colors.greenAccent : PipColors.yellow);

    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: bulbColor,
            boxShadow: [BoxShadow(color: bulbColor.withOpacity(0.5), blurRadius: 10, spreadRadius: 2)],
          ),
        ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(duration: 600.ms),
        Container(width: 6, height: 16, color: Colors.grey[400]),
      ],
    );
  }

  Widget _buildEar({required bool left}) {
    return Container(
      width: 16,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.grey[500],
        borderRadius: BorderRadius.horizontal(
          left: left ? const Radius.circular(8) : Radius.zero,
          right: left ? Radius.zero : const Radius.circular(8),
        ),
      ),
    );
  }

  Widget _buildHead() {
    return Container(
      width: 130,
      height: 94,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [PipColors.purple, Color(0xFF6C3CD2)]),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: PipColors.purple.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFF1E1E2E), borderRadius: BorderRadius.circular(18)),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(left: 20, child: _buildEye()),
              Positioned(right: 20, child: _buildEye()),
              Positioned(bottom: 10, child: _buildMouth()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEye() {
    if (expression == PipExpression.correct) {
      return const Icon(Icons.star, color: PipColors.yellow, size: 24)
          .animate(onPlay: (c) => c.repeat()).rotate(duration: 1.seconds);
    }
    if (expression == PipExpression.incorrect) {
      return const Icon(Icons.close, color: Colors.redAccent, size: 20);
    }
    
    return Container(
      width: 20,
      height: 20,
      decoration: const BoxDecoration(shape: BoxShape.circle, color: PipColors.blue),
    ).animate(onPlay: (c) => c.repeat()).scaleY(begin: 1.0, end: 1.0, duration: 3.seconds).then().scaleY(begin: 1, end: 0.1, duration: 100.ms).then().scaleY(begin: 0.1, end: 1, duration: 100.ms);
  }

  Widget _buildMouth() {
    if (expression == PipExpression.reading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) => Container(
          width: 4, height: 8, margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(color: PipColors.yellow, borderRadius: BorderRadius.circular(2)),
        ).animate(onPlay: (c) => c.repeat(reverse: true)).scaleY(begin: 0.5, end: 1.5, duration: (200 + i * 50).ms)),
      );
    }
    return Container(width: 24, height: 4, decoration: BoxDecoration(color: Colors.white70, borderRadius: BorderRadius.circular(2)));
  }

  Widget _buildBody() {
    return Container(
      width: 100,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Center(
        child: Icon(
          expression == PipExpression.thinking ? Icons.sync : Icons.settings,
          color: PipColors.purple,
          size: 30,
        ).animate(onPlay: (c) => c.repeat()).rotate(duration: 2.seconds),
      ),
    );
  }
}

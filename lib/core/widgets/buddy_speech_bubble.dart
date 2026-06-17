import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/colors.dart';
import '../theme/text_styles.dart';

enum SpeechArrowPosition { top, left, right, bottom }

class BuddySpeechBubble extends StatelessWidget {
  final String text;
  final SpeechArrowPosition arrowPosition;

  const BuddySpeechBubble({
    super.key, 
    required this.text,
    this.arrowPosition = SpeechArrowPosition.top,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Text(
            text,
            style: PipTextStyles.buddyWelcome.copyWith(fontSize: 15, height: 1.3),
            textAlign: TextAlign.center,
          ),
          
          // Arrow pointing to Pip
          Positioned(
            top: arrowPosition == SpeechArrowPosition.top ? -10 : (arrowPosition == SpeechArrowPosition.bottom ? null : 15),
            bottom: arrowPosition == SpeechArrowPosition.bottom ? -10 : null,
            left: arrowPosition == SpeechArrowPosition.left ? -10 : (arrowPosition == SpeechArrowPosition.right ? null : 0),
            right: arrowPosition == SpeechArrowPosition.right ? -10 : (arrowPosition == SpeechArrowPosition.left ? null : 0),
            child: arrowPosition == SpeechArrowPosition.top || arrowPosition == SpeechArrowPosition.bottom
              ? Center(child: _buildTriangle())
              : _buildTriangle(),
          ),
        ],
      ),
    ).animate().scale(duration: 400.ms, curve: Curves.elasticOut).fadeIn();
  }

  Widget _buildTriangle() {
    return CustomPaint(
      painter: _TrianglePainter(position: arrowPosition),
      size: (arrowPosition == SpeechArrowPosition.top || arrowPosition == SpeechArrowPosition.bottom)
          ? const Size(20, 10)
          : const Size(10, 20),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final SpeechArrowPosition position;

  _TrianglePainter({required this.position});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    final path = Path();

    if (position == SpeechArrowPosition.top) {
      path..moveTo(0, size.height)..lineTo(size.width / 2, 0)..lineTo(size.width, size.height)..close();
    } else if (position == SpeechArrowPosition.bottom) {
      path..moveTo(0, 0)..lineTo(size.width / 2, size.height)..lineTo(size.width, 0)..close();
    } else if (position == SpeechArrowPosition.left) {
      path..moveTo(size.width, 0)..lineTo(0, size.height / 2)..lineTo(size.width, size.height)..close();
    } else if (position == SpeechArrowPosition.right) {
      path..moveTo(0, 0)..lineTo(size.width, size.height / 2)..lineTo(0, size.height)..close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1 + controller.value, -1),
              end: Alignment(1, 1 - controller.value),
              colors: const [
                Color(0xff090B18),
                Color(0xff1B1147),
                Color(0xff6320EE),
                Color(0xffF72585),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -120,
                left: -100,
                child: _GlowCircle(
                  size: 280,
                  color: Colors.purple.withOpacity(.25),
                ),
              ),

              Positioned(
                bottom: -120,
                right: -80,
                child: _GlowCircle(
                  size: 260,
                  color: Colors.pinkAccent.withOpacity(.22),
                ),
              ),

              Positioned(
                top: 180,
                right: -70,
                child: _GlowCircle(
                  size: 180,
                  color: Colors.deepPurpleAccent.withOpacity(.18),
                ),
              ),

              Positioned.fill(child: CustomPaint(painter: StarsPainter())),

              widget.child,
            ],
          ),
        );
      },
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: color, blurRadius: 120, spreadRadius: 80),
          ],
        ),
      ),
    );
  }
}

class StarsPainter extends CustomPainter {
  final Random random = Random(7);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(.18);

    for (int i = 0; i < 90; i++) {
      canvas.drawCircle(
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height,
        ),
        random.nextDouble() * 2,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

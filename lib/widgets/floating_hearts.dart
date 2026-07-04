import 'dart:math';
import 'package:flutter/material.dart';

class FloatingHearts extends StatelessWidget {
  const FloatingHearts({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: List.generate(18, (index) {
          final random = Random(index);

          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.2, end: -0.2),
            duration: Duration(seconds: 8 + random.nextInt(8)),
            curve: Curves.linear,
            onEnd: () {},
            builder: (_, value, child) {
              return Align(
                alignment: Alignment(-1 + random.nextDouble() * 2, value),
                child: Opacity(
                  opacity: .15,
                  child: Icon(
                    Icons.favorite,
                    color: Colors.pinkAccent,
                    size: 18 + random.nextDouble() * 20,
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

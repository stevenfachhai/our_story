import 'package:flutter/material.dart';
import 'package:our_story/screen/letter_screen.dart';
import '../widgets/animated_background.dart';
import '../widgets/floating_hearts.dart';
import '../widgets/glass_card.dart';
import '../widgets/glow_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: Stack(
          children: [
            const FloatingHearts(),

            Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: GlassCard(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.favorite,
                        size: 90,
                        color: Colors.pinkAccent,
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        "Hi Dele 🦢",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "I made something just for you.\nPlease read until the end 😊",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 18),
                      ),

                      const SizedBox(height: 35),

                      GlowButton(
                        text: "Continue ",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LetterScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

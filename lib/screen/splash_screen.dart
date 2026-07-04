import 'dart:async';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_fonts/google_fonts.dart';

import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double progress = 0;

  final List<String> messages = [
    "Initializing...",
    "Loading courage...",
    "Finding the right words...",
    "Preparing something special...",
    "Almost ready...",
  ];

  int current = 0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(milliseconds: 900), (timer) {
      if (current < messages.length - 1) {
        setState(() {
          current++;
          progress += .22;
        });
      } else {
        timer.cancel();

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const WelcomeScreen()),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff1A103D), Color(0xff0F1021), Color(0xff2B124C)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite, color: Colors.pinkAccent, size: 90),

                const SizedBox(height: 30),

                Text(
                  "Hello",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 50),

                AnimatedTextKit(
                  repeatForever: false,
                  animatedTexts: [
                    FadeAnimatedText(
                      messages[current],
                      duration: const Duration(milliseconds: 600),
                      textStyle: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: Colors.white12,
                    color: Colors.pinkAccent,
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  "${(progress * 100).toInt()}%",
                  style: GoogleFonts.poppins(
                    color: Colors.white54,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 70),

                Text(
                  "Made by Steven",
                  style: GoogleFonts.poppins(
                    color: Colors.white38,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'success_screen.dart';

class MatchingScreen extends StatefulWidget {
  const MatchingScreen({super.key});

  @override
  State<MatchingScreen> createState() => _MatchingScreenState();
}

class _MatchingScreenState extends State<MatchingScreen> {
  double progress = 0;

  int percent = 0;

  final List<String> messages = [
    "Connecting hearts... ❤️",
    "Finding compatibility... 💕",
    "Reading your smile... 😊",
    "Preparing our future... ✨",
    "Match Found ❤️",
  ];

  int index = 0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(milliseconds: 900), (timer) {
      if (progress < 1) {
        setState(() {
          progress += .25;

          percent = (progress * 100).toInt();

          if (index < messages.length - 1) {
            index++;
          }
        });
      } else {
        timer.cancel();

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const SuccessScreen()),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

            colors: [Color(0xff1A103D), Color(0xff0F1021), Color(0xff2B124C)],
          ),
        ),

        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                TweenAnimationBuilder(
                  tween: Tween(begin: .8, end: 1.2),

                  duration: const Duration(milliseconds: 900),

                  curve: Curves.easeInOut,

                  builder: (_, value, child) {
                    return Transform.scale(
                      scale: value,

                      child: const Icon(
                        Icons.favorite,

                        color: Colors.pinkAccent,

                        size: 110,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                Text(
                  messages[index],

                  textAlign: TextAlign.center,

                  style: GoogleFonts.poppins(
                    color: Colors.white,

                    fontSize: 28,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 50),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),

                  child: LinearProgressIndicator(
                    value: progress,

                    minHeight: 12,

                    color: Colors.pinkAccent,

                    backgroundColor: Colors.white10,
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  "$percent%",

                  style: GoogleFonts.poppins(
                    color: Colors.white,

                    fontSize: 26,

                    fontWeight: FontWeight.bold,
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

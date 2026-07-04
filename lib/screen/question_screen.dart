import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'matching_screen.dart';
import 'think_screen.dart';
import 'no_screen.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  Future<void> _saveAnswer(String answer) async {
    await FirebaseFirestore.instance.collection("answers").add({
      "name": "Deleni",
      "answer": answer,
      "time": FieldValue.serverTimestamp(),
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
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite_rounded,
                    color: Colors.pinkAccent,
                    size: 90,
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "One Last Question...",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 22,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Would you like\nto go on a date with me? ❤️",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 60),

                  // ❤️ YES
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () async {
                        try {
                          await _saveAnswer("YES ❤️");

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MatchingScreen(),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Something went wrong\n$e")),
                          );
                        }
                      },
                      child: const Text(
                        "🤗 YES",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // 🤔 THINK
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white30),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () async {
                        try {
                          await _saveAnswer("Let Me Think 🤔");

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ThinkScreen(),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Something went wrong\n$e")),
                          );
                        }
                      },
                      child: const Text(
                        "🤔 Let Me Think",
                        style: TextStyle(color: Colors.white, fontSize: 19),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // 😔 NO
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: TextButton(
                      onPressed: () async {
                        try {
                          await _saveAnswer("NO 😔");

                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const NoScreen()),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Something went wrong\n$e")),
                          );
                        }
                      },
                      child: const Text(
                        "😔 No",
                        style: TextStyle(color: Colors.white54, fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Add this import
import 'package:url_launcher/url_launcher.dart';

import 'main.dart';
import 'select_age.dart';
import 'mainMenu.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    // We use addPostFrameCallback to ensure the screen is fully built
    // before we try to show a dialog on it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstTimeOpen();
    });
  }

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _checkFirstTimeOpen() async {
    // Get the shared preferences instance
    final prefs = await SharedPreferences.getInstance();

    // Check if our custom key exists. If it doesn't (returns null), default to false.
    bool hasSeenPopup = prefs.getBool('has_seen_welcome_popup') ?? false;
    hasSeenPopup = false;

    if (!hasSeenPopup) {
      // If they haven't seen it, show the popup
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false, // Optional: forces user to tap the button to close
          builder: (BuildContext context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              contentPadding: const EdgeInsets.only(left: 20, right: 20, top: 24, bottom: 8),
              actionsPadding: const EdgeInsets.only(right: 16, bottom: 12, top: 0),
              // title: const Text('Welcome to YouSave'),
              content: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: SingleChildScrollView(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.warning_amber_rounded, color: Colors.red.shade700, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          "MEDICAL DISCLAIMER",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade700,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      // Apple explicitly looks for this exact phrasing
                      "This app is for educational and reference purposes only. It is not a substitute for professional medical training, diagnosis, or emergency services. Only individuals with proper CPR training may use this app in emergency situations. Please seek a doctor's advice in addition to using this app and before making any medical decisions. Always call 911 immediately in a medical emergency.",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "References & Guidelines",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE53935),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "The instructions, compression depths, pacing, and age definitions in this application are derived directly from the official Basic Life Support (BLS) guidelines published by recognized medical authorities.",
                      style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
                    ),
                    const SizedBox(height: 24),

                    _buildSourceCard(
                      title: "American Heart Association (AHA)",
                      description: "2020 American Heart Association Guidelines for CPR and Emergency Cardiovascular Care.",
                      url: "https://cpr.heart.org/en/resuscitation-science/cpr-and-ecc-guidelines",
                    ),

                    const SizedBox(height: 16),

                    _buildSourceCard(
                      title: "American Academy of Pediatrics (AAP)",
                      description: "Pediatric Basic Life Support and Cardiopulmonary Resuscitation Guidelines.",
                      url: "https://www.aap.org/en/patient-care/pediatric-education-for-prehospital-professionals/pepp-guidelines/",
                    ),

                    const SizedBox(height: 16),

                    _buildSourceCard(
                      title: "National Institutes of Health (NIH) / StatPearls",
                      description: "Advanced Cardiac Life Support Clinical Guidelines and Mechanics.",
                      url: "https://www.ncbi.nlm.nih.gov/books/NBK613285/",
                    ),
                  ],
                ),
              ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: const Text(
                    'I Understand',
                    style: TextStyle(color: Color(0xFFE53935), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      }

      // Save that they have now seen the popup so it never shows again
      await prefs.setBool('has_seen_welcome_popup', true);
    }
  }

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();

    return Scaffold(
      // ... the rest of your build method remains exactly the same ...
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Row(
                children: [
                  const SizedBox(width: 15.0),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(1.0),
                      backgroundColor: const Color.fromARGB(255, 255, 71, 71),
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MainMenuPage()),
                      );
                    },
                    child: const Icon(Icons.info, size: 24.0),
                  ),
                ],
              ),

              const Spacer(flex: 1), // Dynamically pushes the title down

              const Text(
                'YOU SAVE',
                style: TextStyle(
                  color: Color(0xFFE53935),
                  fontWeight: FontWeight.w800,
                  fontSize: 52.0,
                  letterSpacing: -0.3,
                ),
              ),
              const Text(
                'Every Beat Counts',
                style: TextStyle(
                  color: Color(0xFFE53935),
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                  letterSpacing: 1.2,
                ),
              ),

              const Spacer(flex: 2), // The flexible spring! Replaces the 170 SizedBox

              GestureDetector(
                onTapDown: (_) => setState(() => _isPressed = true),
                onTapUp: (_) {
                  setState(() => _isPressed = false);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SelectAgePage()),
                  );
                },
                onTapCancel: () => setState(() => _isPressed = false),
                child: Column(
                  children: [
                    AnimatedScale(
                      scale: _isPressed ? 0.92 : 1.0,
                      duration: const Duration(milliseconds: 100),
                      curve: Curves.easeOutCubic,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.favorite,
                            color: const Color.fromARGB(255, 239, 59, 59),
                            size: MediaQuery.of(context).size.width * 0.7,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.22,  // Roughly equivalent to 93
                            height: MediaQuery.of(context).size.width * 0.38,
                            child: CustomPaint(painter: ECGLinesPainter()),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      'CARDIAC ARREST',
                      style: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 237, 66, 66),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 3), // Pushes the heart up slightly from the bottom border
            ],
          ),
        ),
      ),
    );
  }
}

class ECGLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 7
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    double w = size.width;
    double h = size.height;
    double mid = h / 2;

    path.moveTo(w * 0.1, mid);
    path.lineTo(w * 0.37, mid);
    path.lineTo(w * 0.47, mid - h * 0.3);
    path.lineTo(w * 0.52, mid + h * 0.2);
    path.lineTo(w * 0.63, mid);
    path.lineTo(w * 0.9, mid);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

Widget _buildSourceCard({required String title, required String description, required String url}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        // 👇 Here is the fix: Properly parsing the string into a Uri
        onTap: () async {
          final Uri parsedUrl = Uri.parse(url);
          if (!await launchUrl(parsedUrl, mode: LaunchMode.externalApplication)) {
            debugPrint('Could not launch $url');
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.local_hospital, color: Color(0xFFE53935), size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const Icon(Icons.open_in_new, color: Colors.blue, size: 18),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
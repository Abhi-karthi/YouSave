import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ReferencesPage extends StatelessWidget {
  const ReferencesPage({super.key});

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 100,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 18, color: Colors.blue),
          label: const Text(
            "Back",
            style: TextStyle(color: Colors.blue, fontSize: 16),
          ),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.only(left: 10),
            alignment: Alignment.centerLeft,
          ),
        ),
        title: const Text(
          "Medical Sources",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          physics: const BouncingScrollPhysics(),
          children: [
            const Text(
              "References & Guidelines",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE53935),
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "The instructions, compression depths, pacing, and age definitions in this application are derived directly from the official Basic Life Support (BLS) guidelines published by recognized medical authorities.",
              style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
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
    );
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
          onTap: () => _launchUrl(url),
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
}
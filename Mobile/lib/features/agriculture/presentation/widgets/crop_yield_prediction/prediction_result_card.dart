/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/widgets/simple_markdown_text.dart';

class PredictionResultCard extends StatelessWidget {
  final Map<String, String> result;

  const PredictionResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF2D6B3E), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4CAF50).withValues(alpha: 0.15),
            blurRadius: 24,
            spreadRadius: -2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PREDICTION RESULT',
            style: GoogleFonts.dmSans(
              color: const Color(0xFF4CAF50),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: result['yield'] ?? '—',
                  style: GoogleFonts.dmSans(
                    color: const Color.fromARGB(255, 119, 217, 80),
                    fontSize: 44,
                    fontWeight: FontWeight.w700,
                    height: 1.0,
                  ),
                ),
                TextSpan(
                  text: ' ${result['unit'] ?? ''}',
                  style: GoogleFonts.dmSans(
                    color: const Color(0xFFE0E8E8),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ResultChip(label: 'REGION', value: result['region'] ?? ''),
              ResultChip(label: 'CROP', value: result['crop'] ?? ''),
              ResultChip(label: 'YEAR', value: result['year'] ?? ''),
              ResultChip(label: 'TEMP', value: result['temp'] ?? ''),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'Model Confidence',
                style: GoogleFonts.dmSans(
                  color: Colors.white.withValues(alpha: 0.60),
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              Text(
                '${result['confidence'] ?? '87.3'}%',
                style: GoogleFonts.dmSans(
                  color: const Color(0xFF4CAF50),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (double.tryParse(result['confidence'] ?? '87.3') ?? 87.3) / 100,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.12),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
            ),
          ),
          if (result['llmEnhancement'] != null &&
              result['llmEnhancement']!.isNotEmpty) ...[
            const Divider(color: Colors.white10, height: 24),
            Text(
              'AI INSIGHTS',
              style: GoogleFonts.dmSans(
                color: const Color(0xFF4CAF50),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            SimpleMarkdownText(
              result['llmEnhancement']!,
              baseStyle: GoogleFonts.dmSans(
                color: const Color(0xFF7A9A7A),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ResultChip extends StatelessWidget {
  final String label;
  final String value;

  const ResultChip({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2B1A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF2D6B3E), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.dmSans(
              color: const Color(0xFF4CAF50),
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

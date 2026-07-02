/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/utils/helpers.dart';
import '../../../../../core/widgets/simple_markdown_text.dart';

const _kBg = Color(0xFF0A1F10);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);

class ResultSection extends StatelessWidget {
  final Map<String, dynamic>? result;

  const ResultSection({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    if (result == null) return const SizedBox.shrink();

    return DiagnosisResultCard(result: result!);
  }
}

class DiagnosisResultCard extends StatelessWidget {
  final Map<String, dynamic> result;

  const DiagnosisResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final dynamic inner = result['result'];
    final Map<String, dynamic> innerMap = inner is Map ? Map<String, dynamic>.from(inner) : {};

    final status = innerMap['predicted_class'] as String? ?? 
                   innerMap['predicted_disease'] as String? ?? 
                   innerMap['status'] as String? ?? 
                   result['predicted_class'] as String? ??
                   result['predicted_disease'] as String? ??
                   result['status'] as String? ?? 
                   'Unknown';

    final description = innerMap['description'] as String? ?? 
                        result['description'] as String? ?? 
                        '';

    final confidenceVal = innerMap['confidence'] ?? result['confidence'];
    double confidence = 0.0;
    if (confidenceVal != null) {
      if (confidenceVal is num) {
        confidence = confidenceVal.toDouble();
      } else {
        confidence = double.tryParse(confidenceVal.toString().replaceAll('%', '')) ?? 0.0;
      }
    }
    if (confidence > 0.0 && confidence <= 1.0) {
      confidence = confidence * 100;
    }

    final llmEnhancement = result['llmEnhancement'] as String? ?? 
                           innerMap['llmEnhancement'] as String? ?? 
                           '';

    final isHealthy = status.toLowerCase().contains('healthy');
    final iconData = isHealthy ? Icons.check_circle_outline_rounded : Icons.warning_amber_rounded;
    final themeColor = isHealthy ? const Color(0xFF4CAF50) : const Color(0xFFFF9800);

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
            'DIAGNOSIS RESULT',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: themeColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: themeColor.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Icon(
                  iconData,
                  color: themeColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      status,
                      style: GoogleFonts.dmSans(
                        color: themeColor,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                    if (description.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      SimpleMarkdownText(
                        description,
                        baseStyle: GoogleFonts.dmSans(
                          color: _kSubtle,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'Model Confidence',
                style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
              ),
              const Spacer(),
              Text(
                '${Helpers.formatDouble(confidence, fractionDigits: 1)}%',
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: confidence / 100,
              minHeight: 8,
              backgroundColor: _kBg,
              valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
            ),
          ),
          if (llmEnhancement.isNotEmpty) ...[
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
              llmEnhancement,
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

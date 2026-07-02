/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/utils/helpers.dart';
import '../../../../../core/widgets/simple_markdown_text.dart';

const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);

const _kCropData = {
  'rice': ('🍚', 'Requires high rainfall and warm, humid conditions.'),
  'maize': ('🌽', 'Grows well in warm temperatures with moderate rainfall.'),
  'chickpea': (
    '🫛',
    'Performs best in cool, dry conditions with moderate moisture.',
  ),
  'kidneybeans': (
    '🫘',
    'Needs warm weather, steady moisture, and well-drained fertile soil.',
  ),
  'pigeonpeas': (
    '🌿',
    'Tolerates warmer climates and grows well with moderate rainfall.',
  ),
  'mothbeans': (
    '🫘',
    'Adapted to hot, arid environments and low rainfall areas.',
  ),
  'mungbean': (
    '🫛',
    'Prefers warm temperatures and light to moderate rainfall patterns.',
  ),
  'blackgram': (
    '🫘',
    'Thrives in warm regions with well-drained soil and moderate rain.',
  ),
  'lentil': (
    '🫛',
    'Best suited to cool seasons with low to moderate moisture.',
  ),
  'pomegranate': (
    '🍎',
    'Favors warm, dry climates and performs well in well-drained soils.',
  ),
  'banana': ('🍌', 'Needs high humidity, warm weather, and regular rainfall.'),
  'mango': ('🥭', 'Grows best in tropical warmth with a distinct dry period.'),
  'grapes': (
    '🍇',
    'Prefers moderate temperatures, sunlight, and controlled irrigation.',
  ),
  'watermelon': (
    '🍉',
    'Requires warm temperatures and consistent moisture during fruit set.',
  ),
  'muskmelon': (
    '🍈',
    'Performs best in warm, dry climates with light irrigation.',
  ),
  'apple': (
    '🍎',
    'Requires a cool climate, well-drained loamy soils, and balanced moisture.',
  ),
  'orange': (
    '🍊',
    'Thrives in warm subtropical climates with moderate rainfall.',
  ),
  'papaya': (
    '🍈',
    'Needs warm, frost-free climate with high humidity and good drainage.',
  ),
  'coconut': (
    '🥥',
    'Suitable for humid tropical coastal climates and sandy soils.',
  ),
  'cotton': ('🌸', 'Needs hot and dry climate with well-drained fertile soil.'),
  'jute': ('🧵', 'Grows well in warm, humid regions with high rainfall.'),
  'coffee': (
    '☕',
    'Prefers mild temperatures, high humidity, and evenly distributed rain.',
  ),
  'pumpkin': (
    '🎃',
    'Large vine crop requiring warm weather and rich soil.',
  ),
  'cashewnuts': (
    '🥜',
    'Drought-tolerant tropical tree crop requiring warm climates.',
  ),
};

class CropResultCard extends StatelessWidget {
  final Map<String, String> result;

  const CropResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final cropName =
        (result['crop'] ?? 'Unknown').replaceAll(RegExp(r'[{}]'), '').trim();
    final cropInfo = _kCropData[cropName.toLowerCase()];
    final emoji = cropInfo?.$1 ?? '🌱';
    final description = cropInfo?.$2 ?? '';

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
            color: _kPrimary.withValues(alpha: 0.15),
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
            'RECOMMENDED CROP',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: cropName,
                            style: GoogleFonts.dmSans(
                              color: const Color.fromARGB(255, 119, 217, 80),
                              fontSize: 44,
                              fontWeight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    //const SizedBox(height: 6),
                    Text(
                      description,
                      style: GoogleFonts.dmSans(
                        color: _kSubtle.withValues(alpha: 0.95),
                        fontSize: 13,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if ((result['confidence'] ?? '').isNotEmpty &&
              result['confidence'] != '0') ...[
            const SizedBox(height: 14),
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Model Confidence',
                        style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
                      ),
                    ),
                    Text(
                      '${Helpers.formatDouble(double.tryParse(result['confidence'] ?? '0') ?? 0, fractionDigits: 1)}%',
                      style: GoogleFonts.dmSans(
                        color: _kPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (double.tryParse(result['confidence'] ?? '0') ?? 0) / 100,
                    minHeight: 8,
                    backgroundColor: const Color(0xFF0D2B1A),
                    valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
                  ),
                ),
              ],
            ),
          ],
          // const SizedBox(height: 12),
          // Container(
          //   width: double.infinity,
          //   padding: const EdgeInsets.all(14),
          //   decoration: BoxDecoration(
          //     color: _kPrimary.withValues(alpha: 0.08),
          //     borderRadius: BorderRadius.circular(12),
          //     border: Border.all(
          //       color: _kPrimary.withValues(alpha: 0.2),
          //       width: 1,
          //     ),
          //   ),
          //   child: RichText(
          //     text: TextSpan(
          //       style: GoogleFonts.dmSans(
          //         color: _kSubtle,
          //         fontSize: 13,
          //         height: 1.5,
          //       ),
          //       children: [
          //         const TextSpan(text: 'Based on pH '),
          //         TextSpan(
          //           text: ph,
          //           style: const TextStyle(
          //             color: _kPrimary,
          //             fontWeight: FontWeight.w700,
          //           ),
          //         ),
          //         const TextSpan(text: ', '),
          //         TextSpan(
          //           text: '${rainfall}mm',
          //           style: const TextStyle(
          //             color: _kPrimary,
          //             fontWeight: FontWeight.w700,
          //           ),
          //         ),
          //         const TextSpan(text: ' rainfall, '),
          //         TextSpan(
          //           text: '$temp°C',
          //           style: const TextStyle(
          //             color: _kPrimary,
          //             fontWeight: FontWeight.w700,
          //           ),
          //         ),
          //         const TextSpan(text: ' temperature and '),
          //         TextSpan(
          //           text: '$humidity%',
          //           style: const TextStyle(
          //             color: _kPrimary,
          //             fontWeight: FontWeight.w700,
          //           ),
          //         ),
          //         const TextSpan(
          //           text: ' humidity — the model recommends cultivating ',
          //         ),
          //         TextSpan(
          //           text: cropName,
          //           style: const TextStyle(
          //             color: _kPrimary,
          //             fontWeight: FontWeight.w700,
          //           ),
          //         ),
          //         const TextSpan(text: ' for optimal yield.'),
          //       ],
          //     ),
          //   ),
          // ),
          if (result['llmEnhancement'] != null &&
              result['llmEnhancement']!.isNotEmpty) ...[
            const Divider(color: Colors.white10, height: 24),
            Text(
              'AI INSIGHTS',
              style: GoogleFonts.dmSans(
                color: _kPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            SimpleMarkdownText(
              result['llmEnhancement']!,
              baseStyle: GoogleFonts.dmSans(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

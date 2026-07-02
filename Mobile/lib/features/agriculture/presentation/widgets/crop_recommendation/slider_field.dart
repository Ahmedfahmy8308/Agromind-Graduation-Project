/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _kBorder = Color(0xFF1E4C28);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kFieldBg = Color(0xFF0D2B1A);
const _kFieldBorder = Color(0xFF2D6B3E);

class SliderField extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final String badgeText;
  final String minLabel;
  final String maxLabel;
  final ValueChanged<double> onChanged;

  const SliderField({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.badgeText,
    required this.minLabel,
    required this.maxLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: _kFieldBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _kFieldBorder, width: 1),
              ),
              child: Text(
                badgeText,
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4,
            activeTrackColor: _kPrimary,
            inactiveTrackColor: _kBorder,
            thumbColor: _kPrimary,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            overlayColor: _kPrimary.withValues(alpha: 0.15),
          ),
          child: Slider(value: value, min: min, max: max, onChanged: onChanged),
        ),
        const SizedBox(height: 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              minLabel,
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
            Text(
              maxLabel,
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
          ],
        ),
      ],
    );
  }
}

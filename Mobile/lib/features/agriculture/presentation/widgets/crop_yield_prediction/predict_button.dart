/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/utils/helpers.dart';

const _kPrimary = Color(0xFF4CAF50);

class PredictButton extends StatelessWidget {
  final bool isLoading;
  final bool canPredict;
  final VoidCallback onPressed;

  const PredictButton({
    super.key,
    required this.isLoading,
    required this.canPredict,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        onPressed: (isLoading || !canPredict)
            ? null
            : () {
                Helpers.dismissKeyboard();
                onPressed();
              },
        icon:
            isLoading
                ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                : const FaIcon(FontAwesomeIcons.chartLine, size: 16),
        label: Text(
          isLoading ? 'Predicting…' : 'Predict Yield',
          style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _kPrimary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _kPrimary.withValues(alpha: 0.35),
          disabledForegroundColor: Colors.white.withValues(alpha: 0.6),
          side: BorderSide(color: _kPrimary.withValues(alpha: 0.55), width: 1),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/utils/helpers.dart';
import '../../../../../core/widgets/simple_markdown_text.dart';

const _kBorder = Color(0xFF1E4C28);
const _kPrimary = Color(0xFF5CCB43);
const _kSubtle = Color(0xFF7FA087);
const _kFieldFill = Color(0xFF0A2D1A);

class InputCard extends StatelessWidget {
  final TextEditingController nitrogenCtrl;
  final TextEditingController phosphorusCtrl;
  final TextEditingController potassiumCtrl;
  final TextEditingController temperatureCtrl;
  final TextEditingController humidityCtrl;
  final TextEditingController soilPhCtrl;
  final TextEditingController rainfallCtrl;
  final String selectedCrop;
  final List<String> crops;
  final bool isPredicting;
  final bool isFormValid;
  final ValueChanged<String?> onCropChanged;
  final VoidCallback onPredict;

  const InputCard({
    super.key,
    required this.nitrogenCtrl,
    required this.phosphorusCtrl,
    required this.potassiumCtrl,
    required this.temperatureCtrl,
    required this.humidityCtrl,
    required this.soilPhCtrl,
    required this.rainfallCtrl,
    required this.selectedCrop,
    required this.crops,
    required this.isPredicting,
    required this.isFormValid,
    required this.onCropChanged,
    required this.onPredict,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = isFormValid && !isPredicting;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF062316), Color(0xFF05180F)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.14),
            blurRadius: 22,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SOIL AND CLIMATE INPUTS',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          InputField(
            label: 'Nitrogen (N)',
            controller: nitrogenCtrl,
            icon: FontAwesomeIcons.seedling,
            hintText: 'Range: 0 – 150',
          ),
          const SizedBox(height: 12),
          InputField(
            label: 'Phosphorus (P)',
            controller: phosphorusCtrl,
            icon: FontAwesomeIcons.seedling,
            hintText: 'Range: 0 – 150',
          ),
          const SizedBox(height: 12),
          InputField(
            label: 'Potassium (K)',
            controller: potassiumCtrl,
            icon: FontAwesomeIcons.seedling,
            hintText: 'Range: 0 – 210',
          ),
          const SizedBox(height: 12),
          InputField(
            label: 'Temperature',
            controller: temperatureCtrl,
            icon: FontAwesomeIcons.temperatureHalf,
            hintText: 'Range: 1 – 45',
            unit: '°C',
          ),
          const SizedBox(height: 12),
          InputField(
            label: 'Humidity',
            controller: humidityCtrl,
            icon: FontAwesomeIcons.wind,
            hintText: 'Range: 10 – 120',
            unit: '%',
          ),
          const SizedBox(height: 12),
          InputField(
            label: 'Soil pH',
            controller: soilPhCtrl,
            icon: FontAwesomeIcons.vial,
            hintText: 'Range: 2 – 10',
            unit: 'pH',
          ),
          const SizedBox(height: 12),
          InputField(
            label: 'Rainfall',
            controller: rainfallCtrl,
            icon: FontAwesomeIcons.droplet,
            hintText: 'Range: 10 – 300',
            unit: 'mm',
          ),
          const SizedBox(height: 12),
          Text(
            'Crop',
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: _kFieldFill,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _kBorder),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedCrop,
                iconEnabledColor: _kSubtle,
                dropdownColor: const Color(0xFF0A2417),
                isExpanded: true,
                style: GoogleFonts.dmSans(color: Colors.white, fontSize: 15),
                items:
                    crops
                        .map(
                          (crop) => DropdownMenuItem<String>(
                            value: crop,
                            child: Row(
                              children: [
                                const FaIcon(
                                  FontAwesomeIcons.seedling,
                                  size: 12,
                                  color: _kPrimary,
                                ),
                                const SizedBox(width: 10),
                                Text(crop),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                onChanged: onCropChanged,
              ),
            ),
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap:
                isEnabled
                    ? () {
                      Helpers.dismissKeyboard();
                      onPredict();
                    }
                    : null,
            child: Container(
              width: double.infinity,
              height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors:
                      isPredicting
                          ? [
                            _kPrimary.withValues(alpha: 0.65),
                            _kPrimary.withValues(alpha: 0.55),
                          ]
                          : isEnabled
                          ? const [Color(0xFF42A93A), Color(0xFF62D249)]
                          : [
                            _kPrimary.withValues(alpha: 0.35),
                            _kPrimary.withValues(alpha: 0.25),
                          ],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color:
                      isEnabled
                          ? Colors.transparent
                          : _kPrimary.withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isPredicting)
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  else
                    const FaIcon(
                      FontAwesomeIcons.droplet,
                      size: 14,
                      color: Colors.white,
                    ),
                  const SizedBox(width: 10),
                  Text(
                    isPredicting
                        ? 'Recommending...'
                        : 'Recommend Irrigation Type',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                    // style: ElevatedButton.styleFrom(
                    //         backgroundColor: _kPrimary,
                    //         foregroundColor: Colors.white,
                    //         disabledBackgroundColor: _kPrimary.withValues(
                    //           alpha: 0.35,
                    //         ),
                    //         disabledForegroundColor: Colors.white.withValues(
                    //           alpha: 0.5,
                    //         ),
                    //         elevation: 0,
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(14),
                    //         ),
                    //       ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final String? hintText;
  final String? unit;

  const InputField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    this.hintText,
    this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.dmSans(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: _kFieldFill,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _kBorder),
          ),
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: GoogleFonts.dmSans(color: Colors.white, fontSize: 15),
            decoration: InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 14, right: 10),
                child: Icon(icon, color: _kPrimary, size: 12),
              ),
              hintText: hintText,
              hintStyle: GoogleFonts.dmSans(color: _kSubtle, fontSize: 14),
              suffixText: unit,
              suffixStyle: GoogleFonts.dmSans(color: _kSubtle, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }
}

class ResultCard extends StatelessWidget {
  final Map<String, String> result;

  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF062316), Color(0xFF05180F)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.13),
            blurRadius: 22,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RECOMMENDATION RESULT',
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
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: result['method'] ?? 'Flood',
                            style: GoogleFonts.dmSans(
                              color: const Color.fromARGB(255, 119, 217, 80),
                              fontSize: 44,
                              fontWeight: FontWeight.w700,
                              height: 1.0,
                            ),
                          ),
                        ],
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
                    backgroundColor: const Color(0xFF0A2D1A),
                    valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
                  ),
                ),
              ],
            ),
          ],
          const Divider(color: Colors.white10, height: 24),
          const SizedBox(height: 14),
          SimpleMarkdownText(
            result['description'] ?? '',
            baseStyle: GoogleFonts.dmSans(
              color: _kSubtle,
              fontSize: 16 / 1.15,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

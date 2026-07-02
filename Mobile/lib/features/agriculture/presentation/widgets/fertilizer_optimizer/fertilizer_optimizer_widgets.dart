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
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kFieldBg = Color(0xFF0D2B1A);
const _kFieldBorder = Color(0xFF2D6B3E);

class FertilizerCard extends StatelessWidget {
  final String label;
  final List<Widget> children;

  const FertilizerCard({
    super.key,
    required this.label,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kFieldBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.08),
            blurRadius: 20,
            spreadRadius: -2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }
}

class FertilizerDropdownField extends StatelessWidget {
  final String? value;
  final List<String> items;
  final String hint;
  final IconData icon;
  final ValueChanged<String?> onChanged;

  const FertilizerDropdownField({
    super.key,
    required this.value,
    required this.items,
    required this.hint,
    required this.icon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kFieldBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _kFieldBorder, width: 1),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: onChanged,
        borderRadius: BorderRadius.circular(12),
        dropdownColor: const Color(0xFF122E1A),
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: _kSubtle,
          size: 22,
        ),
        hint: Row(
          children: [
            const SizedBox(width: 2),
            FaIcon(icon, color: _kSubtle, size: 14),
            const SizedBox(width: 10),
            Text(
              hint,
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 14),
            ),
          ],
        ),
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        style: GoogleFonts.dmSans(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        items:
            items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
      ),
    );
  }
}

class FertilizerTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hint;
  final IconData icon;
  final String? suffix;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const FertilizerTextField({
    super.key,
    required this.controller,
    this.hint,
    required this.icon,
    this.suffix,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: GoogleFonts.dmSans(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.dmSans(color: _kSubtle, fontSize: 14),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Icon(icon, color: _kSubtle, size: 18),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixText: suffix,
        suffixStyle: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
        filled: true,
        fillColor: _kFieldBg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _kFieldBorder, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _kPrimary, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _kFieldBorder, width: 1),
        ),
      ),
    );
  }
}

class NutrientSliderRow extends StatelessWidget {
  final String nutrient;
  final double value;
  final Color color;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;

  const NutrientSliderRow({
    super.key,
    required this.nutrient,
    required this.value,
    required this.color,
    required this.onChanged,
    this.min = 0.0,
    this.max = 100.0,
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
              nutrient,
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${value.toInt()}%',
              style: GoogleFonts.dmSans(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 3,
            activeTrackColor: color,
            inactiveTrackColor: _kBorder,
            thumbColor: color,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
            overlayColor: color.withValues(alpha: 0.15),
          ),
          child: Slider(value: value, min: min, max: max, onChanged: onChanged),
        ),
      ],
    );
  }
}

class FieldLabel extends StatelessWidget {
  final String text;

  const FieldLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.dmSans(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class FertilizerResultCard extends StatelessWidget {
  final Map<String, String> result;

  const FertilizerResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final confidence = double.tryParse(result['confidence'] ?? '') ?? 0;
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
            'RECOMMENDED FERTILIZER',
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
              // Container(
              //   width: 58,
              //   height: 58,
              //   decoration: BoxDecoration(
              //     color: _kPrimary.withValues(alpha: 0.12),
              //     borderRadius: BorderRadius.circular(14),
              //     border: Border.all(
              //       color: _kPrimary.withValues(alpha: 0.25),
              //       width: 1,
              //     ),
              //   ),
              //   child: const Center(
              //     child: FaIcon(
              //       FontAwesomeIcons.flask,
              //       size: 22,
              //       color: _kPrimary,
              //     ),
              //   ),
              // ),
              const SizedBox(width: 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: result['npk'] ?? '',
                                  style: GoogleFonts.dmSans(
                                    color: const Color.fromARGB(
                                      255,
                                      119,
                                      217,
                                      80,
                                    ),
                                    fontSize: 44,
                                    fontWeight: FontWeight.w700,
                                    height: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: _kFieldBg,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: _kFieldBorder, width: 1),
                          ),
                          child: Text(
                            'N-P-K',
                            style: GoogleFonts.dmSans(
                              color: _kSubtle,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 3,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 1.3,
                      children: [
                        ResultChip(label: 'CROP', value: result['crop'] ?? '–'),
                        ResultChip(
                          label: 'SOIL TYPE',
                          value: result['soilType'] ?? '–',
                        ),
                        ResultChip(
                          label: 'GROWTH STAGE',
                          value: result['growthStage'] ?? '–',
                        ),
                        ResultChip(
                          label: 'N LEVEL',
                          value: result['nLevel'] ?? '–',
                        ),
                        ResultChip(
                          label: 'P LEVEL',
                          value: result['pLevel'] ?? '–',
                        ),
                        ResultChip(
                          label: 'K LEVEL',
                          value: result['kLevel'] ?? '–',
                        ),
                      ],
                    ),
                    //const SizedBox(height: 12),
                    if ((result['confidence'] ?? '').isNotEmpty) ...[
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'Model Confidence',
                            style: GoogleFonts.dmSans(
                              color: _kSubtle,
                              fontSize: 12,
                            ),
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
                          backgroundColor: _kFieldBg,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            _kPrimary,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    const Divider(color: Colors.white10, height: 24),
                    const SizedBox(height: 8),
                    SimpleMarkdownText(
                      result['description'] ?? '',
                      baseStyle: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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
              color: _kPrimary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

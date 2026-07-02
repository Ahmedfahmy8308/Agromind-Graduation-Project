/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/crop_yield_form_constants.dart';
import '../../viewmodels/crop_yield_view_model.dart';
import 'field_label.dart';
import 'input_dropdown.dart';
import 'input_text_field.dart';
import 'predict_button.dart';

const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kFieldBorder = Color(0xFF2D6B3E);

class InputCard extends StatelessWidget {
  final CropYieldViewModel viewModel;
  final VoidCallback onPredict;

  const InputCard({
    super.key,
    required this.viewModel,
    required this.onPredict,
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
      child: Form(
        key: viewModel.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'INPUT PARAMETERS',
              style: GoogleFonts.dmSans(
                color: _kPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 22),
            FormField<String>(
              initialValue: viewModel.selectedRegion,
              validator: (value) {
                if ((value ?? '').isEmpty) return 'Growing region is required';
                return null;
              },
              builder: (field) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FieldLabel('Growing Region'),
                    const SizedBox(height: 8),
                    InputDropdown(
                      value: viewModel.selectedRegion,
                      items: cropYieldRegions,
                      icon: Icons.location_on_outlined,
                      onChanged: (v) {
                        viewModel.setRegion(v);
                        field.didChange(v);
                      },
                    ),
                    if (field.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 6, left: 4),
                        child: Text(
                          field.errorText!,
                          style: GoogleFonts.dmSans(
                            color: Colors.red.shade300,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 18),
            FormField<String>(
              initialValue: viewModel.selectedCrop,
              validator: (value) {
                if ((value ?? '').isEmpty) return 'Crop type is required';
                return null;
              },
              builder: (field) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FieldLabel('Crop Type'),
                    const SizedBox(height: 8),
                    InputDropdown(
                      value: viewModel.selectedCrop,
                      items: cropYieldCrops,
                      icon: FontAwesomeIcons.seedling,
                      iconSize: 15,
                      onChanged: (v) {
                        viewModel.setCrop(v);
                        field.didChange(v);
                      },
                    ),
                    if (field.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 6, left: 4),
                        child: Text(
                          field.errorText!,
                          style: GoogleFonts.dmSans(
                            color: Colors.red.shade300,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 18),
            const FieldLabel('Harvest Year'),
            const SizedBox(height: 8),
            InputTextField(
              controller: viewModel.yearController,
              icon: Icons.calendar_today_rounded,
              hintText: 'e.g. 2012',
              keyboardType: TextInputType.number,
              validator: viewModel.validateYear,
            ),
            const SizedBox(height: 4),
            Text(
              'Range: 2007 – 2015',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
            const SizedBox(height: 18),
            const FieldLabel('Average Rainfall'),
            const SizedBox(height: 8),
            InputTextField(
              controller: viewModel.rainfallController,
              icon: FontAwesomeIcons.cloudRain,
              iconSize: 15,
              hintText: 'e.g. 1060',
              suffix: 'mm/yr',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: viewModel.validateRainfall,
            ),
            const SizedBox(height: 4),
            Text(
              'Range: 0 – 400,000 mm/yr',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
            const SizedBox(height: 18),
            const FieldLabel('Pesticide Usage'),
            const SizedBox(height: 8),
            InputTextField(
              controller: viewModel.pesticideController,
              icon: FontAwesomeIcons.flask,
              iconSize: 15,
              hintText: 'e.g. 0.8',
              suffix: 't/ha',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: viewModel.validatePesticide,
            ),
            const SizedBox(height: 4),
            Text(
              'Range: 0.5 – 1.2 t/ha',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
            const SizedBox(height: 18),
            const FieldLabel('Average Temperature'),
            const SizedBox(height: 8),
            InputTextField(
              controller: viewModel.tempController,
              icon: FontAwesomeIcons.temperatureHigh,
              iconSize: 15,
              hintText: 'e.g. 28.6',
              suffix: '°C',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: viewModel.validateTemperature,
            ),
            const SizedBox(height: 4),
            Text(
              'Range: 0 – 40 °C',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
            const SizedBox(height: 28),
            PredictButton(
              isLoading: viewModel.isLoading,
              canPredict: viewModel.isFormValid,
              onPressed: onPredict,
            ),
          ],
        ),
      ),
    );
  }
}

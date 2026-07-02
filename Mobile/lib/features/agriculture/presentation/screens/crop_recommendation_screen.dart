/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:agromind/dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../widgets/crop_recommendation/crop_result_card.dart';
import '../widgets/crop_recommendation/custom_text_field.dart';
import '../widgets/crop_recommendation/field_label.dart';
import '../widgets/crop_recommendation/param_chip.dart';
import '../widgets/crop_recommendation/slider_field.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';

// ────────────────────────────────────────────────────────────────
// Design constants
// ────────────────────────────────────────────────────────────────
const _kBg = Color(0xFF0A1F10);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kFieldBorder = Color(0xFF2D6B3E);

class CropRecommendationScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const CropRecommendationScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<CropRecommendationScreen> createState() =>
      _CropRecommendationScreenState();
}

class _CropRecommendationScreenState
    extends ConsumerState<CropRecommendationScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _resultKey = GlobalKey();
  int _historyToken = 0;

  void _scrollToOutput() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_resultKey.currentContext != null) {
        Scrollable.ensureVisible(
          _resultKey.currentContext!,
          alignment: 0.0,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
        );
        return;
      }
      Helpers.scrollToOutput(_scrollController, toStart: true);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _recommendCrop() async {
    final didRecommend =
        await ref.read(cropRecommendationViewModelProvider).recommendCrop();
    if (!mounted || !didRecommend) return;
    setState(() {
      _historyToken++;
    });
    _scrollToOutput();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(cropRecommendationViewModelProvider);
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            DashboardTopBar(onMenuTap: widget.onMenuTap),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Header ──────────────────────────────────
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: _kPrimary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.seedling,
                              size: 15,
                              color: _kPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Crop ',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Recommendation',
                                style: GoogleFonts.dmSans(
                                  color: _kPrimary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter your soil and climate parameters to receive an AI-driven recommendation for the most suitable crop to cultivate.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ── Parameters card ─────────────────────────
                    Container(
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
                              'SOIL & CLIMATE PARAMETERS',
                              style: GoogleFonts.dmSans(
                                color: _kPrimary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 22),

                            // ── Soil pH slider ─────────────────────
                            SliderField(
                              label: 'Soil pH',
                              value: viewModel.soilPh,
                              min: 2.2,
                              max: 11,
                              badgeText:
                                  '${viewModel.soilPh.toStringAsFixed(1)} pH',
                              minLabel: '2.2 pH',
                              maxLabel: '11.0 pH',
                              onChanged: viewModel.setSoilPh,
                            ),
                            const SizedBox(height: 20),

                            // ── Humidity slider ────────────────────
                            SliderField(
                              label: 'Humidity',
                              value: viewModel.humidity,
                              min: 0,
                              max: 100,
                              badgeText: '${viewModel.humidity.toInt()} %',
                              minLabel: '0 %',
                              maxLabel: '100 %',
                              onChanged: viewModel.setHumidity,
                            ),
                            const SizedBox(height: 20),

                            // ── Average Rainfall ───────────────────
                            const FieldLabel('Average Rainfall'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: viewModel.rainfallController,
                              icon: FontAwesomeIcons.cloudRain,
                              hintText: 'e.g. 1000',
                              suffix: 'mm',
                              keyboardType: TextInputType.number,
                              validator: viewModel.validateRainfall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Range: 10 – 6000 mm',
                              style: GoogleFonts.dmSans(
                                color: _kSubtle,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 18),

                            // ── Temperature ────────────────────────
                            const FieldLabel('Temperature'),
                            const SizedBox(height: 8),
                            CustomTextField(
                              controller: viewModel.tempController,
                              icon: FontAwesomeIcons.temperatureHigh,
                              hintText: 'e.g. 25',
                              suffix: '°C',
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              validator: viewModel.validateTemperature,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Range: 6.2 – 50 °C',
                              style: GoogleFonts.dmSans(
                                color: _kSubtle,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // ── Parameter summary chips ─────────────
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                ParamChip(
                                  icon: Icons.science_outlined,
                                  label: 'pH:',
                                  value: viewModel.soilPh.toStringAsFixed(1),
                                ),
                                ParamChip(
                                  iconWidget: const FaIcon(
                                    FontAwesomeIcons.cloudRain,
                                    size: 12,
                                    color: _kPrimary,
                                  ),
                                  label: 'Rainfall:',
                                  value:
                                      '${viewModel.rainfallController.text} mm',
                                ),
                                ParamChip(
                                  iconWidget: const FaIcon(
                                    FontAwesomeIcons.temperatureHigh,
                                    size: 12,
                                    color: _kPrimary,
                                  ),
                                  label: 'Temp:',
                                  value: '${viewModel.tempController.text}°C',
                                ),
                                ParamChip(
                                  iconWidget: const FaIcon(
                                    FontAwesomeIcons.water,
                                    size: 12,
                                    color: _kPrimary,
                                  ),
                                  label: 'Humidity:',
                                  value: '${viewModel.humidity.toInt()}%',
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // ── Recommend button ───────────────────
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: ElevatedButton.icon(
                                onPressed:
                                    (viewModel.loading ||
                                            !viewModel.isFormValid)
                                        ? null
                                        : () {
                                          Helpers.dismissKeyboard();
                                          _recommendCrop();
                                        },
                                icon:
                                    viewModel.loading
                                        ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                        : const FaIcon(
                                          FontAwesomeIcons.seedling,
                                          size: 16,
                                        ),
                                label: Text(
                                  viewModel.loading
                                      ? 'Recommending…'
                                      : 'Recommend Crop',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _kPrimary,
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor: _kPrimary.withValues(
                                    alpha: 0.35,
                                  ),
                                  disabledForegroundColor: Colors.white
                                      .withValues(alpha: 0.5),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Recommendation result ────────────────────
                    if (viewModel.result != null) ...[
                      const SizedBox(height: 24),
                      CropResultCard(
                        key: _resultKey,
                        result: viewModel.result!,
                      ),
                    ],

                    PredictionHistoryPanel(
                      title: 'Crop recommendation history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(cropRecommendationServiceProvider)
                            .getHistory(page: page, pageSize: pageSize);
                        return PaginatedHistory<PredictionHistoryRecord>(
                          items:
                              history.items
                                  .map(
                                    (e) => PredictionHistoryRecord(
                                      id: e.id,
                                      createdAt: e.createdAt,
                                      aiResultJson: e.aiResultJson,
                                      llmEnhancement: e.llmEnhancement,
                                      inputJson: e.inputJson,
                                    ),
                                  )
                                  .toList(),
                          totalCount: history.totalCount,
                          page: history.page,
                          pageSize: history.pageSize,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

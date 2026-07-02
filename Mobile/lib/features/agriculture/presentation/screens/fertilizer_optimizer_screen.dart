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
import '../../data/models/fertilizer_optimization_model.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../widgets/fertilizer_optimizer/fertilizer_optimizer_widgets.dart';

const _kBg = Color(0xFF0A1F10);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);

const _kSoilTypes = ['Sandy', 'Clay', 'Silty', 'Chalky', 'Loamy'];
const _kCropTypes = [
  'Wheat',
  'Tomato',
  'Cotton',
  'Maize',
  'Potato',
  'Rice',
  'Sugarcane',
];
const _kGrowthStages = ['Harvest', 'Vegetative', 'Flowering', 'Sowing'];

int _optionIndex(List<String> options, String? value) {
  if (value == null) return 0;
  final t = value.trim();
  final i = options.indexWhere((e) => e.trim() == t);
  return i >= 0 ? i : 0;
}

String _fertilizerHeadline(dynamic result) {
  if (result is Map) {
    final m = Map<String, dynamic>.from(result);
    final name = m['recommended_fertilizer'] ?? m['recommendedFertilizer'];
    if (name != null && name.toString().isNotEmpty) return name.toString();
  }
  return '—';
}

String _fertilizerConfidence(dynamic result) {
  if (result is Map) {
    final m = Map<String, dynamic>.from(result);
    final value = m['confidence'];
    if (value != null) return value.toString();
  }
  return '';
}

String _fertilizerDescription(dynamic result, String? llm) {
  if (llm != null && llm.trim().isNotEmpty) {
    return llm.trim();
  }
  return 'Recommendation from Core agriculture model.';
}

class FertilizerOptimizerScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const FertilizerOptimizerScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<FertilizerOptimizerScreen> createState() =>
      _FertilizerOptimizerScreenState();
}

class _FertilizerOptimizerScreenState
    extends ConsumerState<FertilizerOptimizerScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _resultKey = GlobalKey();
  int _historyToken = 0;
  final _moistureCtrl = TextEditingController();
  final _phCtrl = TextEditingController();
  final _organicCarbonCtrl = TextEditingController();
  String? _soilType;

  double _n = 80;
  double _p = 40;
  double _k = 35;
  final _nCtrl = TextEditingController();
  final _pCtrl = TextEditingController();
  final _kCtrl = TextEditingController();

  String? _cropType;
  String? _growthStage;

  bool _loading = false;
  Map<String, String>? _result;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _moistureCtrl.addListener(_onInputChanged);
    _phCtrl.addListener(_onInputChanged);
    _organicCarbonCtrl.addListener(_onInputChanged);
    _nCtrl.addListener(_onInputChanged);
    _pCtrl.addListener(_onInputChanged);
    _kCtrl.addListener(_onInputChanged);
    _nCtrl.text = '80';
    _pCtrl.text = '40';
    _kCtrl.text = '35';
  }

  void _onInputChanged() {
    if (mounted) setState(() {});
  }

  bool get _isFormValid {
    return _moistureCtrl.text.trim().isNotEmpty &&
        _phCtrl.text.trim().isNotEmpty &&
        _organicCarbonCtrl.text.trim().isNotEmpty &&
        _nCtrl.text.trim().isNotEmpty &&
        _pCtrl.text.trim().isNotEmpty &&
        _kCtrl.text.trim().isNotEmpty &&
        _soilType != null &&
        _cropType != null &&
        _growthStage != null;
  }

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
    _moistureCtrl.removeListener(_onInputChanged);
    _phCtrl.removeListener(_onInputChanged);
    _organicCarbonCtrl.removeListener(_onInputChanged);
    _nCtrl.removeListener(_onInputChanged);
    _pCtrl.removeListener(_onInputChanged);
    _kCtrl.removeListener(_onInputChanged);
    _scrollController.dispose();
    _moistureCtrl.dispose();
    _phCtrl.dispose();
    _organicCarbonCtrl.dispose();
    _nCtrl.dispose();
    _pCtrl.dispose();
    _kCtrl.dispose();
    super.dispose();
  }

  void _syncNSlider(String v) {
    final val = double.tryParse(v);
    if (val != null && val >= 0 && val <= 100) {
      setState(() => _n = val);
    }
  }

  void _syncPSlider(String v) {
    final val = double.tryParse(v);
    if (val != null && val >= 0 && val <= 100) {
      setState(() => _p = val);
    }
  }

  void _syncKSlider(String v) {
    final val = double.tryParse(v);
    if (val != null && val >= 0 && val <= 100) {
      setState(() => _k = val);
    }
  }

  void _syncNField(double v) {
    setState(() {
      _n = v;
      _nCtrl.text = v.toInt().toString();
    });
  }

  void _syncPField(double v) {
    setState(() {
      _p = v;
      _pCtrl.text = v.toInt().toString();
    });
  }

  void _syncKField(double v) {
    setState(() {
      _k = v;
      _kCtrl.text = v.toInt().toString();
    });
  }

  Future<void> _optimizeFertilizer() async {
    if (!_isFormValid) return;

    final moistureVal = double.tryParse(_moistureCtrl.text.trim());
    final phVal = double.tryParse(_phCtrl.text.trim());
    final ocVal = double.tryParse(_organicCarbonCtrl.text.trim());

    if (moistureVal == null || moistureVal < 0 || moistureVal > 100) {
      setState(() {
        _errorMessage = 'Soil Moisture must be between 0 and 100%';
      });
      return;
    }
    if (phVal == null || phVal < 2.2 || phVal > 11) {
      setState(() {
        _errorMessage = 'Soil pH must be between 2.2 and 11';
      });
      return;
    }
    if (ocVal == null || ocVal < 0 || ocVal > 5) {
      setState(() {
        _errorMessage = 'Organic Carbon must be between 0 and 5 g/kg';
      });
      return;
    }

    setState(() {
      _loading = true;
      _errorMessage = null;
      _result = null;
    });

    final crop = _cropType!.trim();
    final stage = _growthStage!.trim();
    final soil = _soilType!.trim();

    try {
      final service = ref.read(fertilizerOptimizationServiceProvider);
      final res = await service.predict(
        FertilizerOptimizationRequest(
          temperature: 25,
          humidity: 55,
          moisture: double.parse(_moistureCtrl.text.trim()),
          soilType: _optionIndex(_kSoilTypes, _soilType).toDouble(),
          cropType: _optionIndex(_kCropTypes, _cropType).toDouble(),
          nitrogen: _n,
          potassium: _k,
          phosphorous: _p,
          soilPh: double.parse(_phCtrl.text.trim()),
          organicCarbon: double.parse(_organicCarbonCtrl.text.trim()),
          cropGrowthStage:
              _optionIndex(_kGrowthStages, _growthStage).toDouble(),
        ),
      );

      if (!mounted) return;
      setState(() {
        _loading = false;
        _historyToken++;
        _result = {
          'npk': _fertilizerHeadline(res.result),
          'confidence': _fertilizerConfidence(res.result),
          'description': _fertilizerDescription(res.result, res.llmEnhancement),
          'crop': crop,
          'soilType': soil,
          'growthStage': stage,
          'nLevel': '${_n.toInt()}%',
          'pLevel': '${_p.toInt()}%',
          'kLevel': '${_k.toInt()}%',
        };
      });
      _scrollToOutput();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
                              FontAwesomeIcons.flask,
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
                                text: 'Fertilizer ',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Optimizer',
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
                      'Input your soil chemistry and crop details to receive a precise fertilizer recommendation that maximizes growth efficiency.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
                    FertilizerCard(
                      label: 'SOIL PROPERTIES',
                      children: [
                        const FieldLabel('Soil Moisture'),
                        const SizedBox(height: 8),
                        FertilizerTextField(
                          controller: _moistureCtrl,
                          hint: 'e.g. 45',
                          icon: FontAwesomeIcons.droplet,
                          suffix: '%',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Range: 0–100%',
                          style: GoogleFonts.dmSans(
                            color: _kSubtle,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 18),
                        const FieldLabel('Soil Type'),
                        const SizedBox(height: 8),
                        FertilizerDropdownField(
                          value: _soilType,
                          items: _kSoilTypes,
                          hint: 'Select soil type',
                          icon: FontAwesomeIcons.layerGroup,
                          onChanged: (v) => setState(() => _soilType = v),
                        ),
                        const SizedBox(height: 18),
                        const FieldLabel('Soil pH'),
                        const SizedBox(height: 8),
                        FertilizerTextField(
                          controller: _phCtrl,
                          hint: 'e.g. 6.5',
                          icon: Icons.science_outlined,
                          suffix: 'pH',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Range: 2.2–11',
                          style: GoogleFonts.dmSans(
                            color: _kSubtle,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 18),
                        const FieldLabel('Organic Carbon'),
                        const SizedBox(height: 8),
                        FertilizerTextField(
                          controller: _organicCarbonCtrl,
                          hint: 'e.g. 1.8',
                          icon: FontAwesomeIcons.leaf,
                          suffix: 'g/kg',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Range: 0–5',
                          style: GoogleFonts.dmSans(
                            color: _kSubtle,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 18),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FertilizerCard(
                      label: 'NUTRIENT LEVELS',
                      children: [
                        NutrientSliderRow(
                          nutrient: 'Nitrogen (N)',
                          value: _n,
                          color: _kPrimary,
                          onChanged: _syncNField,
                          min: 10,
                          max: 200,
                        ),
                        const SizedBox(height: 14),
                        NutrientSliderRow(
                          nutrient: 'Phosphorus (P)',
                          value: _p,
                          color: _kPrimary,
                          onChanged: _syncPField,
                        ),
                        const SizedBox(height: 14),
                        NutrientSliderRow(
                          nutrient: 'Potassium (K)',
                          value: _k,
                          color: _kPrimary,
                          onChanged: _syncKField,
                        ),
                        // const SizedBox(height: 22),
                        // const FieldLabel('Nitrogen'),
                        // const SizedBox(height: 8),
                        // FertilizerTextField(
                        //   controller: _nCtrl,
                        //   hint: 'e.g. 80',
                        //   icon: FontAwesomeIcons.chartBar,
                        //   suffix: '%',
                        //   keyboardType: TextInputType.number,
                        //   onChanged: _syncNSlider,
                        // ),
                        // const SizedBox(height: 18),
                        // const FieldLabel('Phosphorus'),
                        // const SizedBox(height: 8),
                        // FertilizerTextField(
                        //   controller: _pCtrl,
                        //   hint: 'e.g. 40',
                        //   icon: FontAwesomeIcons.chartBar,
                        //   suffix: '%',
                        //   keyboardType: TextInputType.number,
                        //   onChanged: _syncPSlider,
                        // ),
                        // const SizedBox(height: 18),
                        // const FieldLabel('Potassium'),
                        // const SizedBox(height: 8),
                        // FertilizerTextField(
                        //   controller: _kCtrl,
                        //   hint: 'e.g. 35',
                        //   icon: FontAwesomeIcons.chartBar,
                        //   suffix: '%',
                        //   keyboardType: TextInputType.number,
                        //   onChanged: _syncKSlider,
                        // ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FertilizerCard(
                      label: 'CROP INFORMATION',
                      children: [
                        const FieldLabel('Crop Type'),
                        const SizedBox(height: 8),
                        FertilizerDropdownField(
                          value: _cropType,
                          items: _kCropTypes,
                          hint: 'Select crop type',
                          icon: FontAwesomeIcons.seedling,
                          onChanged: (v) => setState(() => _cropType = v),
                        ),
                        const SizedBox(height: 18),
                        const FieldLabel('Growth Stage'),
                        const SizedBox(height: 8),
                        FertilizerDropdownField(
                          value: _growthStage,
                          items: _kGrowthStages,
                          hint: 'Select growth stage',
                          icon: FontAwesomeIcons.leaf,
                          onChanged: (v) => setState(() => _growthStage = v),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton.icon(
                            onPressed:
                                (_loading || !_isFormValid)
                                    ? null
                                    : () {
                                      Helpers.dismissKeyboard();
                                      _optimizeFertilizer();
                                    },
                            icon:
                                _loading
                                    ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                    : const FaIcon(
                                      FontAwesomeIcons.flask,
                                      size: 16,
                                    ),
                            label: Text(
                              _loading ? 'Optimizing…' : 'Optimize Fertilizer',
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
                              disabledForegroundColor: Colors.white.withValues(
                                alpha: 0.5,
                              ),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage!,
                        style: GoogleFonts.dmSans(
                          color: const Color(0xFFF87171),
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ],
                    if (_result != null) ...[
                      const SizedBox(height: 24),
                      FertilizerResultCard(key: _resultKey, result: _result!),
                    ],
                    PredictionHistoryPanel(
                      title: 'Fertilizer optimization history',
                      accentColor: _kPrimary,
                      borderColor: const Color(0xFF2D6B3E),
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(fertilizerOptimizationServiceProvider)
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

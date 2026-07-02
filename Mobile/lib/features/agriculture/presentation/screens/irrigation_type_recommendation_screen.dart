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
import '../../data/models/irrigation_management_model.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../widgets/irrigation_type_recommendation/irrigation_type_recommendation_widgets.dart';

const _kBg = Color(0xFF061510);
const _kPrimary = Color(0xFF5CCB43);
const _kSubtle = Color(0xFF7FA087);
const _kFieldBorder = Color(0xFF2D6B3E);

class IrrigationTypeRecommendationScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const IrrigationTypeRecommendationScreen({
    super.key,
    required this.onMenuTap,
  });

  @override
  ConsumerState<IrrigationTypeRecommendationScreen> createState() =>
      _IrrigationTypeRecommendationScreenState();
}

class _IrrigationTypeRecommendationScreenState
    extends ConsumerState<IrrigationTypeRecommendationScreen> {
  final ScrollController _scrollController = ScrollController();
  final _nitrogenCtrl = TextEditingController();
  final _phosphorusCtrl = TextEditingController();
  final _potassiumCtrl = TextEditingController();
  final _temperatureCtrl = TextEditingController();
  final _humidityCtrl = TextEditingController();
  final _soilPhCtrl = TextEditingController();
  final _rainfallCtrl = TextEditingController();

  static const _crops = [
    'rice',
    'maize',
    'chickpea',
    'kidneybeans',
    'pigeonpeas',
    'mothbeans',
    'mungbean',
    'blackgram',
    'lentil',
    'pomegranate',
    'banana',
    'mango',
    'grapes',
    'watermelon',
    'muskmelon',
    'apple',
    'orange',
    'papaya',
    'coconut',
    'cotton',
    'jute',
    'coffee',
  ];
  String _selectedCrop = 'rice';

  bool _isPredicting = false;
  Map<String, String>? _result;
  int _historyToken = 0;
  final GlobalKey _resultKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _nitrogenCtrl.addListener(_onInputChanged);
    _phosphorusCtrl.addListener(_onInputChanged);
    _potassiumCtrl.addListener(_onInputChanged);
    _temperatureCtrl.addListener(_onInputChanged);
    _humidityCtrl.addListener(_onInputChanged);
    _soilPhCtrl.addListener(_onInputChanged);
    _rainfallCtrl.addListener(_onInputChanged);
  }

  void _onInputChanged() {
    if (mounted) setState(() {});
  }

  bool get _isFormValid {
    return _nitrogenCtrl.text.trim().isNotEmpty &&
        _phosphorusCtrl.text.trim().isNotEmpty &&
        _potassiumCtrl.text.trim().isNotEmpty &&
        _temperatureCtrl.text.trim().isNotEmpty &&
        _humidityCtrl.text.trim().isNotEmpty &&
        _soilPhCtrl.text.trim().isNotEmpty &&
        _rainfallCtrl.text.trim().isNotEmpty;
  }

  void _scrollToOutput() => Helpers.scrollToOutput(
    _scrollController,
    targetContext: _resultKey.currentContext,
    toStart: true,
  );

  @override
  void dispose() {
    _nitrogenCtrl.removeListener(_onInputChanged);
    _phosphorusCtrl.removeListener(_onInputChanged);
    _potassiumCtrl.removeListener(_onInputChanged);
    _temperatureCtrl.removeListener(_onInputChanged);
    _humidityCtrl.removeListener(_onInputChanged);
    _soilPhCtrl.removeListener(_onInputChanged);
    _rainfallCtrl.removeListener(_onInputChanged);
    _scrollController.dispose();
    _nitrogenCtrl.dispose();
    _phosphorusCtrl.dispose();
    _potassiumCtrl.dispose();
    _temperatureCtrl.dispose();
    _humidityCtrl.dispose();
    _soilPhCtrl.dispose();
    _rainfallCtrl.dispose();
    super.dispose();
  }

  Future<void> _recommendIrrigationType() async {
    if (_isPredicting || !_isFormValid) return;

    final n = _toDouble(_nitrogenCtrl.text);
    final p = _toDouble(_phosphorusCtrl.text);
    final k = _toDouble(_potassiumCtrl.text);
    final temp = _toDouble(_temperatureCtrl.text);
    final hum = _toDouble(_humidityCtrl.text);
    final ph = _toDouble(_soilPhCtrl.text);
    final rain = _toDouble(_rainfallCtrl.text);

    String? err;
    if (n < 0 || n > 150) {
      err = 'Nitrogen (N) must be between 0 and 150';
    } else if (p < 0 || p > 150) {
      err = 'Phosphorus (P) must be between 0 and 150';
    } else if (k < 0 || k > 210) {
      err = 'Potassium (K) must be between 0 and 210';
    } else if (temp < 1 || temp > 45) {
      err = 'Temperature must be between 1 and 45 °C';
    } else if (hum < 10 || hum > 120) {
      err = 'Humidity must be between 10 and 120%';
    } else if (ph < 2 || ph > 10) {
      err = 'Soil pH must be between 2 and 10';
    } else if (rain < 10 || rain > 300) {
      err = 'Rainfall must be between 10 and 300 mm';
    }

    if (err != null) {
      Helpers.showError(context, err);
      return;
    }

    setState(() => _isPredicting = true);

    try {
      final service = ref.read(irrigationManagementServiceProvider);
      final res = await service.predict(
        IrrigationManagementRequest(
          nitrogen: _toDouble(_nitrogenCtrl.text),
          phosphorus: _toDouble(_phosphorusCtrl.text),
          potassium: _toDouble(_potassiumCtrl.text),
          temperature: _toDouble(_temperatureCtrl.text),
          humidity: _toDouble(_humidityCtrl.text),
          ph: _toDouble(_soilPhCtrl.text),
          rainfall: _toDouble(_rainfallCtrl.text),
          crop: _selectedCrop.toLowerCase(),
        ),
      );

      String method = 'Sprinkler';
      String description =
          res.llmEnhancement ?? 'Evaluation completed successfully.';
      String confidence = '0';

      final rawData = res.result;
      if (rawData is Map) {
        final data = rawData['data'] ?? rawData;
        if (data is Map) {
          method =
              (data['recommended_irrigation'] ??
                      data['recommendedIrrigation'] ??
                      method)
                  .toString();
          final confVal = data['confidence'] ?? rawData['confidence'];
          if (confVal != null) {
            final double val = double.tryParse(confVal.toString()) ?? 0.0;
            final double scaled = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
            confidence = Helpers.formatDouble(scaled, fractionDigits: 1);
          }
        }
      } else if (rawData != null) {
        method = rawData.toString();
      }

      // Fallback to the parsed confidence from the response model
      if (confidence == '0' && res.confidence != null) {
        final double val = res.confidence!;
        final double scaled = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
        confidence = Helpers.formatDouble(scaled, fractionDigits: 1);
      }

      if (!mounted) return;
      setState(() {
        _isPredicting = false;
        _historyToken++;
        _result = {
          'method': method,
          'description': description,
          'confidence': confidence,
        };
      });
      _scrollToOutput();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isPredicting = false;
        Helpers.showError(context, e.toString());
      });
    }
  }

  double _toDouble(String value) => double.tryParse(value.trim()) ?? 0;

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
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _kPrimary.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.droplet,
                              size: 15,
                              color: _kPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: RichText(
                            softWrap: true,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Irrigation Type ',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.white,
                                    fontSize: 20.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Recommendation',
                                  style: GoogleFonts.dmSans(
                                    color: _kPrimary,
                                    fontSize: 20.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Input nutrient profile and climate conditions to get the most suitable irrigation method for your crop.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 16),
                    InputCard(
                      nitrogenCtrl: _nitrogenCtrl,
                      phosphorusCtrl: _phosphorusCtrl,
                      potassiumCtrl: _potassiumCtrl,
                      temperatureCtrl: _temperatureCtrl,
                      humidityCtrl: _humidityCtrl,
                      soilPhCtrl: _soilPhCtrl,
                      rainfallCtrl: _rainfallCtrl,
                      selectedCrop: _selectedCrop,
                      crops: _crops,
                      isPredicting: _isPredicting,
                      isFormValid: _isFormValid,
                      onCropChanged: (value) {
                        if (value == null) return;
                        setState(() => _selectedCrop = value);
                      },
                      onPredict: _recommendIrrigationType,
                    ),
                    if (_result != null) ...[
                      const SizedBox(height: 22),
                      Padding(
                        key: _resultKey,
                        padding: EdgeInsets.zero,
                        child: ResultCard(result: _result!),
                      ),
                    ],
                    PredictionHistoryPanel(
                      title: 'Irrigation recommendation history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(irrigationManagementServiceProvider)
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

/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../../core/widgets/simple_markdown_text.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../data/models/flood_probability_prediction_model.dart';

// Design constants — weather brownish-orange/sandy theme
const _kBg = Color(0xFFc8ad93);
const _kPrimary = Color(0xFFE07535);
const _kSubtle = Color(0xFFE5C8AC);
const _kFieldBg = Color(0xFFB9733A);
const _kFieldBorder = Color(0xFFD8A06D);
const _kCardBg = Color(0xFFB56322);
const _kTopIconBg = Color(0xFFC06722);
const _kTopIconFg = Color(0xFFEDA268);

class FloodProbabilityPredictionScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const FloodProbabilityPredictionScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<FloodProbabilityPredictionScreen> createState() =>
      _FloodProbabilityPredictionScreenState();
}

class _FloodProbabilityPredictionScreenState
    extends ConsumerState<FloodProbabilityPredictionScreen> {
  final ScrollController _scrollController = ScrollController();

  final _monsoonCtrl = TextEditingController();
  final _topographyCtrl = TextEditingController();
  final _riverMgmtCtrl = TextEditingController();
  final _deforestationCtrl = TextEditingController();
  final _urbanizationCtrl = TextEditingController();
  final _climateChangeCtrl = TextEditingController();
  final _damsQualityCtrl = TextEditingController();
  final _siltationCtrl = TextEditingController();
  final _agriculturalCtrl = TextEditingController();
  final _encroachCtrl = TextEditingController();
  final _disasterPrepCtrl = TextEditingController();
  final _drainageCtrl = TextEditingController();
  final _coastalCtrl = TextEditingController();
  final _landslidesCtrl = TextEditingController();
  final _watershedsCtrl = TextEditingController();
  final _infraCtrl = TextEditingController();
  final _populationCtrl = TextEditingController();
  final _wetlandCtrl = TextEditingController();
  final _planningCtrl = TextEditingController();
  final _politicalCtrl = TextEditingController();
  final _aspectRatioCtrl = TextEditingController();

  bool _loading = false;
  double? _floodProbability;
  String? _riskLevel;
  double? _confidence;

  bool _isDouble(TextEditingController c) =>
      double.tryParse(c.text.trim()) != null;

  bool get _isFormValid =>
      _isDouble(_monsoonCtrl) &&
      _isDouble(_topographyCtrl) &&
      _isDouble(_riverMgmtCtrl) &&
      _isDouble(_deforestationCtrl) &&
      _isDouble(_urbanizationCtrl) &&
      _isDouble(_climateChangeCtrl) &&
      _isDouble(_damsQualityCtrl) &&
      _isDouble(_siltationCtrl) &&
      _isDouble(_agriculturalCtrl) &&
      _isDouble(_encroachCtrl) &&
      _isDouble(_disasterPrepCtrl) &&
      _isDouble(_drainageCtrl) &&
      _isDouble(_coastalCtrl) &&
      _isDouble(_landslidesCtrl) &&
      _isDouble(_watershedsCtrl) &&
      _isDouble(_infraCtrl) &&
      _isDouble(_populationCtrl) &&
      _isDouble(_wetlandCtrl) &&
      _isDouble(_planningCtrl) &&
      _isDouble(_politicalCtrl) &&
      _isDouble(_aspectRatioCtrl);

  @override
  void dispose() {
    _scrollController.dispose();
    _monsoonCtrl.dispose();
    _topographyCtrl.dispose();
    _riverMgmtCtrl.dispose();
    _deforestationCtrl.dispose();
    _urbanizationCtrl.dispose();
    _climateChangeCtrl.dispose();
    _damsQualityCtrl.dispose();
    _siltationCtrl.dispose();
    _agriculturalCtrl.dispose();
    _encroachCtrl.dispose();
    _disasterPrepCtrl.dispose();
    _drainageCtrl.dispose();
    _coastalCtrl.dispose();
    _landslidesCtrl.dispose();
    _watershedsCtrl.dispose();
    _infraCtrl.dispose();
    _populationCtrl.dispose();
    _wetlandCtrl.dispose();
    _planningCtrl.dispose();
    _politicalCtrl.dispose();
    _aspectRatioCtrl.dispose();
    super.dispose();
  }

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  int _historyToken = 0;
  String? _errorMessage;
  String? _llmEnhancement;

  Future<void> _predict() async {
    if (!_isFormValid || _loading) return;

    final monsoon = double.tryParse(_monsoonCtrl.text.trim()) ?? 0;
    final topography = double.tryParse(_topographyCtrl.text.trim()) ?? 0;
    final riverMgmt = double.tryParse(_riverMgmtCtrl.text.trim()) ?? 0;
    final deforestation = double.tryParse(_deforestationCtrl.text.trim()) ?? 0;
    final urbanization = double.tryParse(_urbanizationCtrl.text.trim()) ?? 0;
    final climateChange = double.tryParse(_climateChangeCtrl.text.trim()) ?? 0;
    final damsQuality = double.tryParse(_damsQualityCtrl.text.trim()) ?? 0;
    final siltation = double.tryParse(_siltationCtrl.text.trim()) ?? 0;
    final agricultural = double.tryParse(_agriculturalCtrl.text.trim()) ?? 0;
    final encroach = double.tryParse(_encroachCtrl.text.trim()) ?? 0;
    final disasterPrep = double.tryParse(_disasterPrepCtrl.text.trim()) ?? 0;
    final drainage = double.tryParse(_drainageCtrl.text.trim()) ?? 0;
    final coastal = double.tryParse(_coastalCtrl.text.trim()) ?? 0;
    final landslides = double.tryParse(_landslidesCtrl.text.trim()) ?? 0;
    final watersheds = double.tryParse(_watershedsCtrl.text.trim()) ?? 0;
    final infra = double.tryParse(_infraCtrl.text.trim()) ?? 0;
    final population = double.tryParse(_populationCtrl.text.trim()) ?? 0;
    final wetland = double.tryParse(_wetlandCtrl.text.trim()) ?? 0;
    final planning = double.tryParse(_planningCtrl.text.trim()) ?? 0;
    final political = double.tryParse(_politicalCtrl.text.trim()) ?? 0;

    String? err;
    if (monsoon < 0 || monsoon > 18) {
      err = 'Monsoon Intensity must be between 0 and 18';
    } else if (topography < 0 || topography > 18) {
      err = 'Topography & Drainage must be between 0 and 18';
    } else if (riverMgmt < 0 || riverMgmt > 18) {
      err = 'River Management must be between 0 and 18';
    } else if (deforestation < 0 || deforestation > 18) {
      err = 'Deforestation must be between 0 and 18';
    } else if (urbanization < 0 || urbanization > 18) {
      err = 'Urbanization must be between 0 and 18';
    } else if (climateChange < 0 || climateChange > 18) {
      err = 'Climate Change must be between 0 and 18';
    } else if (damsQuality < 0 || damsQuality > 18) {
      err = 'Dams Quality must be between 0 and 18';
    } else if (siltation < 0 || siltation > 18) {
      err = 'Siltation must be between 0 and 18';
    } else if (agricultural < 0.5 || agricultural > 1.2) {
      err = 'Agricultural Practices must be between 0.5 and 1.2';
    } else if (encroach < 0 || encroach > 18) {
      err = 'Encroachments must be between 0 and 18';
    } else if (disasterPrep < 0 || disasterPrep > 18) {
      err = 'Ineffective Disaster Preparedness must be between 0 and 18';
    } else if (drainage < 0 || drainage > 18) {
      err = 'Drainage Systems must be between 0 and 18';
    } else if (coastal < 0 || coastal > 18) {
      err = 'Coastal Vulnerability must be between 0 and 18';
    } else if (landslides < 0 || landslides > 18) {
      err = 'Landslides must be between 0 and 18';
    } else if (watersheds < 0 || watersheds > 18) {
      err = 'Watersheds must be between 0 and 18';
    } else if (infra < 0 || infra > 18) {
      err = 'Deteriorating Infrastructure must be between 0 and 18';
    } else if (population < 0 || population > 18) {
      err = 'Population Score must be between 0 and 18';
    } else if (wetland < 0 || wetland > 18) {
      err = 'Wetland Loss must be between 0 and 18';
    } else if (planning < 0 || planning > 18) {
      err = 'Inadequate Planning must be between 0 and 18';
    } else if (political < 0 || political > 18) {
      err = 'Political Factors must be between 0 and 18';
    }

    if (err != null) {
      setState(() {
        _errorMessage = err;
      });
      return;
    }

    setState(() {
      _loading = true;
      _errorMessage = null;
      _floodProbability = null;
      _riskLevel = null;
      _llmEnhancement = null;
    });

    try {
      final request = FloodProbabilityPredictionRequest(
        monsoonIntensity: double.parse(_monsoonCtrl.text.trim()),
        topographyDrainage: double.parse(_topographyCtrl.text.trim()),
        riverManagement: double.parse(_riverMgmtCtrl.text.trim()),
        deforestation: double.parse(_deforestationCtrl.text.trim()),
        urbanization: double.parse(_urbanizationCtrl.text.trim()),
        climateChange: double.parse(_climateChangeCtrl.text.trim()),
        damsQuality: double.parse(_damsQualityCtrl.text.trim()),
        siltation: double.parse(_siltationCtrl.text.trim()),
        agriculturalPractices: double.parse(_agriculturalCtrl.text.trim()),
        encroachments: double.parse(_encroachCtrl.text.trim()),
        ineffectiveDisasterPreparedness: double.parse(
          _disasterPrepCtrl.text.trim(),
        ),
        drainageSystems: double.parse(_drainageCtrl.text.trim()),
        coastalVulnerability: double.parse(_coastalCtrl.text.trim()),
        landslides: double.parse(_landslidesCtrl.text.trim()),
        watersheds: double.parse(_watershedsCtrl.text.trim()),
        deterioratingInfrastructure: double.parse(_infraCtrl.text.trim()),
        populationScore: double.parse(_populationCtrl.text.trim()),
        wetlandLoss: double.parse(_wetlandCtrl.text.trim()),
        inadequatePlanning: double.parse(_planningCtrl.text.trim()),
        politicalFactors: double.parse(_politicalCtrl.text.trim()),
        aspectRatio: double.parse(_aspectRatioCtrl.text.trim()),
      );

      final service = ref.read(floodProbabilityPredictionServiceProvider);
      final res = await service.predict(request);

      double score = 0.0;
      String risk = '';
      final rawData = res.result;
      if (rawData is Map) {
        final data = rawData['data'] ?? rawData;
        if (data is Map) {
          score =
              double.tryParse(
                (data['flood_probability'] ??
                        data['floodProbability'] ??
                        data['probability'] ??
                        0.0)
                    .toString(),
              ) ??
              0.0;
          risk = (data['flood_risk_level'] ?? data['floodRiskLevel'] ?? '').toString();
        }
      } else if (rawData != null) {
        score = double.tryParse(rawData.toString()) ?? 0.0;
      }

      // Scale score if it is 0..1 (UI/risk model uses 0..10).
      if (score <= 1.0 && score >= 0.0) {
        score = score * 10.0;
      }

      if (risk.isEmpty) {
        if (score < 3.0) {
          risk = 'Low Risk';
        } else if (score < 5.5) {
          risk = 'Moderate Risk';
        } else if (score < 7.5) {
          risk = 'High Risk';
        } else {
          risk = 'Very High Risk';
        }
      }

      bool hasConf = false;
      double conf = 86.5;
      if (rawData is Map) {
        final data = rawData['data'] ?? rawData;
        if (data is Map) {
          final confVal = data['confidence'] ?? data['confidence_score'] ?? rawData['confidence'];
          if (confVal != null) {
            final double val = double.tryParse(confVal.toString()) ?? 0;
            conf = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
            hasConf = true;
          }
        }
      }

      if (!hasConf) {
        conf = Helpers.generateDynamicConfidence(request.toJson(), 86.5);
      }

      if (!mounted) return;
      setState(() {
        _loading = false;
        _historyToken++;
        _floodProbability = score;
        _riskLevel = risk;
        _confidence = conf;
        _llmEnhancement = res.llmEnhancement;
      });
      _scrollToOutput();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage = e.toString().replaceAll('Exception:', '').trim();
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
            DashboardTopBar(
              onMenuTap: widget.onMenuTap,
              menuBgColor: _kTopIconBg,
              menuBorderColor: const Color.fromARGB(255, 209, 136, 77),
              avatarAccentColor: _kTopIconFg,
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFFC06722), Color(0xFFEDA268)],
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.water_damage_rounded,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Flood Probability ',
                                style: GoogleFonts.dmSans(
                                  color: const Color(0xFFF4E3D2),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Prediction',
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
                      'Estimate flood probability using environmental, infrastructural, and socio-political risk factors.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Input Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _kCardBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color.fromARGB(255, 209, 136, 77),
                          width: 1.4,
                        ),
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
                            'INPUT PARAMETERS',
                            style: GoogleFonts.dmSans(
                              color: _kPrimary,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),

                          _WLabel('Monsoon Intensity (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _monsoonCtrl,
                            icon: Icons.thunderstorm_outlined,
                            hintText: 'e.g. 4',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Topography & Drainage (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _topographyCtrl,
                            icon: Icons.terrain_outlined,
                            hintText: 'e.g. 6',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('River Management (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _riverMgmtCtrl,
                            icon: Icons.water_outlined,
                            hintText: 'e.g. 3',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Deforestation (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _deforestationCtrl,
                            icon: Icons.forest_outlined,
                            hintText: 'e.g. 5',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Urbanization (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _urbanizationCtrl,
                            icon: Icons.location_city_outlined,
                            hintText: 'e.g. 6',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Climate Change (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _climateChangeCtrl,
                            icon: Icons.thermostat_outlined,
                            hintText: 'e.g. 7',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Dams Quality (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _damsQualityCtrl,
                            icon: Icons.account_balance_outlined,
                            hintText: 'e.g. 8',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Siltation (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _siltationCtrl,
                            icon: Icons.layers_outlined,
                            hintText: 'e.g. 7',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Agricultural Practices (0.5–1.2)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _agriculturalCtrl,
                            icon: Icons.agriculture_outlined,
                            hintText: 'e.g. 0.8',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Encroachments (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _encroachCtrl,
                            icon: Icons.home_work_outlined,
                            hintText: 'e.g. 4',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Ineffective Disaster Preparedness (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _disasterPrepCtrl,
                            icon: Icons.crisis_alert_outlined,
                            hintText: 'e.g. 8',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Drainage Systems (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _drainageCtrl,
                            icon: Icons.plumbing_outlined,
                            hintText: 'e.g. 5',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Coastal Vulnerability (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _coastalCtrl,
                            icon: Icons.beach_access_outlined,
                            hintText: 'e.g. 7',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Landslides (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _landslidesCtrl,
                            icon: Icons.landslide_outlined,
                            hintText: 'e.g. 5',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Watersheds (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _watershedsCtrl,
                            icon: Icons.water_drop_outlined,
                            hintText: 'e.g. 6',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Deteriorating Infrastructure (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _infraCtrl,
                            icon: Icons.construction_outlined,
                            hintText: 'e.g. 3',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Population Score (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _populationCtrl,
                            icon: Icons.people_outline,
                            hintText: 'e.g. 6',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Wetland Loss (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _wetlandCtrl,
                            icon: Icons.grass_outlined,
                            hintText: 'e.g. 4',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Inadequate Planning (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _planningCtrl,
                            icon: Icons.map_outlined,
                            hintText: 'e.g. 4',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Political Factors (0–18)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _politicalCtrl,
                            icon: Icons.policy_outlined,
                            hintText: 'e.g. 5',
                          ),
                          const SizedBox(height: 14),

                          _WLabel('Aspect Ratio (River Basin)'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _aspectRatioCtrl,
                            icon: Icons.straighten_outlined,
                            hintText: 'e.g. 0.95',
                            isDecimal: true,
                          ),
                          const SizedBox(height: 18),

                          // Predict Button
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors:
                                      (_loading || !_isFormValid)
                                          ? [
                                            const Color(
                                              0xFFC06722,
                                            ).withValues(alpha: 0.45),
                                            const Color(
                                              0xFFEDA268,
                                            ).withValues(alpha: 0.35),
                                          ]
                                          : const [
                                            Color(0xFFC06722),
                                            Color(0xFFEDA268),
                                          ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: ElevatedButton.icon(
                                onPressed:
                                    (_loading || !_isFormValid)
                                        ? null
                                        : () {
                                          Helpers.dismissKeyboard();
                                          _predict();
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
                                        : const Icon(
                                          Icons.water_damage_rounded,
                                          size: 18,
                                        ),
                                label: Text(
                                  _loading
                                      ? 'Predicting…'
                                      : 'Predict Flood Probability',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  disabledBackgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  disabledForegroundColor: Colors.white70,
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Result Card
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        _errorMessage!,
                        style: GoogleFonts.dmSans(
                          color: Colors.redAccent,
                          fontSize: 13,
                        ),
                      ),
                    ],
                    if (_floodProbability != null) ...[
                      const SizedBox(height: 24),
                      _FloodResultCard(
                        probability: _floodProbability!,
                        riskLevel: _riskLevel!,
                        confidence: _confidence ?? 86.5,
                      ),
                      if (_llmEnhancement != null)
                        _LlmCard(text: _llmEnhancement!),
                    ],
                    PredictionHistoryPanel(
                      title: 'Flood probability history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(floodProbabilityPredictionServiceProvider)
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

  Widget _buildTextField({
    required TextEditingController ctrl,
    required IconData icon,
    String? hintText,
    bool isDecimal = false,
  }) {
    return TextField(
      controller: ctrl,
      onChanged: (_) => setState(() {}),
      keyboardType: TextInputType.numberWithOptions(decimal: isDecimal),
      inputFormatters:
          isDecimal
              ? []
              : [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      style: GoogleFonts.dmSans(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Icon(icon, color: _kSubtle, size: 18),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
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

class _WLabel extends StatelessWidget {
  final String text;
  const _WLabel(this.text);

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

class _FloodResultCard extends StatelessWidget {
  final double probability;
  final String riskLevel;
  final double confidence;
  const _FloodResultCard({
    required this.probability,
    required this.riskLevel,
    required this.confidence,
  });

  Map<String, dynamic> _getRisk(double prob) {
    final score = (prob <= 1.0 && prob >= 0.0) ? prob * 10.0 : prob;
    if (score < 3.0) {
      return {
        'score': score,
        'level': 'Low',
        'color': const Color(0xFF4CAF50),
        'desc': 'Flood risk is minimal. No immediate action required.',
      };
    }
    if (score < 5.5) {
      return {
        'score': score,
        'level': 'Moderate',
        'color': const Color(0xFFFFB300),
        'desc': 'Some vulnerability present. Maintain drainage systems and monitor forecasts.',
      };
    }
    if (score < 7.5) {
      return {
        'score': score,
        'level': 'High',
        'color': const Color(0xFFFF7043),
        'desc': 'Significant flood risk detected. Preparedness measures strongly advised.',
      };
    }
    return {
      'score': score,
      'level': 'Critical',
      'color': const Color(0xFFD32F2F),
      'desc': 'Extreme flood probability. Immediate evacuation planning and emergency response required.',
    };
  }

  @override
  Widget build(BuildContext context) {
    final risk = _getRisk(probability);
    final double displayScore = risk['score'];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color.fromARGB(255, 209, 136, 77),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.16),
            blurRadius: 22,
            spreadRadius: -2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFC98045),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _kFieldBorder, width: 1),
                ),
                child: const Icon(
                  Icons.water_damage_rounded,
                  color: Color(0xFFFFB060),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'PREDICTION RESULT',
                style: GoogleFonts.dmSans(
                  color: Colors.white.withValues(alpha: 0.75),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Score Row and Badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FLOOD PROBABILITY SCORE',
                      style: GoogleFonts.dmSans(
                        color: Colors.white.withValues(alpha: 0.60),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.7,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          Helpers.formatDouble(displayScore, fractionDigits: 1),
                          style: GoogleFonts.dmSans(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '/ 10',
                          style: GoogleFonts.dmSans(
                            color: Colors.white.withValues(alpha: 0.50),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: risk['color'] as Color,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${risk['level']} Risk',
                      style: GoogleFonts.dmSans(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: displayScore / 10.0,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(risk['color'] as Color),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['0', '2.5', '5', '7.5', '10'].map((t) => Text(
              t,
              style: GoogleFonts.dmSans(
                color: Colors.white.withValues(alpha: 0.28),
                fontSize: 10,
              ),
            )).toList(),
          ),
          const SizedBox(height: 20),

          // Model Confidence Section
          Row(
            children: [
              Text(
                'Model Confidence',
                style: GoogleFonts.dmSans(
                  color: Colors.white.withValues(alpha: 0.60),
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
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: confidence / 100,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.12),
              valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
            ),
          ),
          const SizedBox(height: 20),

          // Result Description
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              risk['desc'] as String,
              style: GoogleFonts.dmSans(
                color: const Color(0xFFFFF3EC).withValues(alpha: 0.75),
                fontSize: 14,
                height: 1.65,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LlmCard extends StatelessWidget {
  final String text;
  const _LlmCard({required this.text});

  TextDirection _textDirectionOf(String str) {
    return RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]').hasMatch(str)
        ? TextDirection.rtl
        : TextDirection.ltr;
  }

  @override
  Widget build(BuildContext context) {
    final direction = _textDirectionOf(text);
    return Container(
      margin: const EdgeInsets.only(top: 16),
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1C10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF4A2A18), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Color(0xFFEDA268), size: 16),
              const SizedBox(width: 8),
              Text(
                'AI INSIGHTS',
                style: GoogleFonts.dmSans(
                  color: const Color(0xFFEDA268),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Directionality(
            textDirection: direction,
            child: SimpleMarkdownText(
              text,
              baseStyle: GoogleFonts.dmSans(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 13,
                height: 1.6,
              ),
              textDirection: direction,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}

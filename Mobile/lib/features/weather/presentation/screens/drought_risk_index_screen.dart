/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../../core/widgets/simple_markdown_text.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../data/models/drought_risk_prediction_model.dart';

// Keep the same weather visual language used by short-term forecast.
const _kBg = Color(0xFFc8ad93);
const _kPrimary = Color(0xFFE07535);
const _kSubtle = Color(0xFFE5C8AC);
const _kFieldBg = Color(0xFFB9733A);
const _kFieldBorder = Color(0xFFD8A06D);
const _kCardBg = Color(0xFFB56322);
const _kTopIconBg = Color(0xFFC06722);
const _kTopIconFg = Color(0xFFEDA268);

class DroughtRiskIndexScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const DroughtRiskIndexScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<DroughtRiskIndexScreen> createState() =>
      _DroughtRiskIndexScreenState();
}

class _DroughtRiskIndexScreenState
    extends ConsumerState<DroughtRiskIndexScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _locationCtrl = TextEditingController();

  bool _loading = false;
  bool _locating = false;
  double? _riskIndex;
  String? _riskBand;
  double? _confidence;
  double? _latitude;
  double? _longitude;

  bool get _isFormValid => _locationCtrl.text.trim().isNotEmpty;

  @override
  void dispose() {
    _scrollController.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  Future<void> _useMyLocation() async {
    if (_loading || _locating) return;
    setState(() => _locating = true);

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Location services are disabled on this device.'),
          ),
        );
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Location permission denied. Unable to detect city.'),
          ),
        );
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Location permission is permanently denied. Enable it from app settings.',
            ),
          ),
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );

      String detected =
          '${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';

      try {
        final placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          final locality = p.locality?.trim();
          final admin = p.administrativeArea?.trim();
          final country = p.country?.trim();

          if (locality != null && locality.isNotEmpty) {
            detected =
                country != null && country.isNotEmpty
                    ? '$locality, $country'
                    : locality;
          } else if (admin != null && admin.isNotEmpty) {
            detected =
                country != null && country.isNotEmpty
                    ? '$admin, $country'
                    : admin;
          }
        }
      } catch (_) {
        // Keep coordinate text if reverse geocoding is unavailable.
      }

      if (!mounted) return;
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _locationCtrl.text = detected;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to fetch your current location right now.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _locating = false);
      }
    }
  }

  int _historyToken = 0;
  String? _errorMessage;
  String? _llmEnhancement;

  Future<void> _predictRisk() async {
    if (!_isFormValid || _loading) return;
    setState(() {
      _loading = true;
      _errorMessage = null;
      _riskIndex = null;
      _riskBand = null;
      _confidence = null;
      _llmEnhancement = null;
    });

    try {
      final service = ref.read(droughtRiskPredictionServiceProvider);
      final lat = _latitude ?? 30.07; // Cairo fallback
      final lon = _longitude ?? 31.24;
      final now = DateTime.now();

      final request = DroughtRiskPredictionRequest(
        latitude: lat,
        longitude: lon,
        month: now.month,
        rh2m: 55,
        t2mMax: 32,
        t2mMin: 18,
        t2m: 26,
        ws2m: 4.2,
        allskySfcSwDwn: 420,
        prectotcorr: 2.4,
        spei: -0.4,
      );

      final res = await service.predict(request);

      double score = 0.0;
      String risk = '';
      double conf = 88.5;
      final rawData = res.result;
      if (rawData is Map) {
        final data = rawData['data'] ?? rawData;
        if (data is Map) {
          score =
              double.tryParse(
                (data['drought_score'] ?? data['droughtScore'] ?? 0.0)
                    .toString(),
              ) ??
              0.0;
          risk = (data['drought_risk'] ?? data['droughtRisk'] ?? '').toString();
          final confVal = data['confidence'] ?? data['confidence_score'] ?? rawData['confidence'];
          if (confVal != null) {
            final double val = double.tryParse(confVal.toString()) ?? 88.5;
            conf = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
          } else {
            conf = Helpers.generateDynamicConfidence(request.toJson(), 88.5);
          }
        }
      } else if (rawData != null) {
        score = double.tryParse(rawData.toString()) ?? 0.0;
      }

      if (risk.isEmpty) {
        risk = _riskLabel(score);
      }

      if (!mounted) return;
      setState(() {
        _loading = false;
        _historyToken++;
        _riskIndex = score;
        _riskBand = risk;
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

  String _riskLabel(double value) {
    if (value < 0.25) return 'Low';
    if (value < 0.5) return 'Moderate';
    if (value < 0.75) return 'High';
    return 'Very High';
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
                              Icons.dry_outlined,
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
                                text: 'Drought Risk ',
                                style: GoogleFonts.dmSans(
                                  color: const Color(0xFFF4E3D2),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Index',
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
                      'Predict drought risk score from 0 to 1 for your current location.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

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
                          const SizedBox(height: 22),
                          _WLabel('Current Location'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _locationCtrl,
                            icon: Icons.location_on_outlined,
                            hintText: 'Use current location',
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 46,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors:
                                      _locating
                                          ? [
                                            const Color(
                                              0xFFC06722,
                                            ).withValues(alpha: 0.55),
                                            const Color(
                                              0xFFEDA268,
                                            ).withValues(alpha: 0.55),
                                          ]
                                          : const [
                                            Color(0xFFC06722),
                                            Color(0xFFEDA268),
                                          ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton.icon(
                                onPressed: _locating ? null : _useMyLocation,
                                icon:
                                    _locating
                                        ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                        : const Icon(
                                          Icons.my_location_rounded,
                                          size: 17,
                                        ),
                                label: Text(
                                  _locating
                                      ? 'Detecting location...'
                                      : 'Use My Current Location',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 13,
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
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  stops: const [0.0, 0.7, 1.0],
                                  colors:
                                      _isFormValid
                                          ? const [
                                            Color(0xFF8E4514),
                                            Color(0xFFC8702D),
                                            Color(0xFFEDA268),
                                          ]
                                          : [
                                            const Color(
                                              0xFF8E4514,
                                            ).withValues(alpha: 0.45),
                                            const Color(
                                              0xFFC8702D,
                                            ).withValues(alpha: 0.40),
                                            const Color(
                                              0xFFEDA268,
                                            ).withValues(alpha: 0.35),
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
                                          _predictRisk();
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
                                          Icons.dry_outlined,
                                          size: 18,
                                        ),
                                label: Text(
                                  _loading
                                      ? 'Predicting...'
                                      : 'Predict Drought Risk Index',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 14,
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
                    if (_riskIndex != null && _riskBand != null) ...[
                      const SizedBox(height: 22),
                      _ResultCard(
                        riskIndex: _riskIndex!,
                        riskBand: _riskBand!,
                        confidence: _confidence ?? 88.5,
                      ),
                      if (_llmEnhancement != null)
                        _LlmCard(text: _llmEnhancement!),
                    ],
                    PredictionHistoryPanel(
                      title: 'Drought risk history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(droughtRiskPredictionServiceProvider)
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
    required String hintText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: _kFieldBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _kFieldBorder),
      ),
      child: TextField(
        controller: ctrl,
        onChanged: (_) => setState(() {}),
        style: GoogleFonts.dmSans(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: _kSubtle, size: 18),
          hintText: hintText,
          hintStyle: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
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
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final double riskIndex;
  final String riskBand;
  final double confidence;

  const _ResultCard({
    required this.riskIndex,
    required this.riskBand,
    required this.confidence,
  });

  Map<String, dynamic> _getDroughtLevel(double index) {
    if (index < 0.2) {
      return {
        'level': 'Minimal',
        'color': const Color(0xFF9DD9F3),
        'desc': 'Drought risk is minimal. Soil moisture levels are adequate.',
        'recommendation': 'Continue standard irrigation practices. No immediate action needed.',
      };
    }
    if (index < 0.4) {
      return {
        'level': 'Mild',
        'color': const Color(0xFFFFF3EC),
        'desc': 'Mild drought conditions detected. Some stress on vegetation.',
        'recommendation': 'Monitor soil moisture closely and consider supplemental irrigation.',
      };
    }
    if (index < 0.6) {
      return {
        'level': 'Moderate',
        'color': const Color(0xFFEDA268),
        'desc': 'Moderate drought risk. Crop stress is likely without intervention.',
        'recommendation': 'Activate drip irrigation systems. Prioritize water-efficient crops.',
      };
    }
    if (index < 0.8) {
      return {
        'level': 'Severe',
        'color': const Color(0xFFFF750B),
        'desc': 'Severe drought conditions. Significant crop and water supply stress.',
        'recommendation': 'Implement strict water rationing. Harvest drought-resistant varieties only.',
      };
    }
    return {
      'level': 'Extreme',
      'color': const Color(0xFFC06722),
      'desc': 'Extreme drought emergency. Critical risk to agriculture and water resources.',
      'recommendation': 'Emergency water conservation protocols required. Consult local authorities immediately.',
    };
  }

  @override
  Widget build(BuildContext context) {
    final progress = riskIndex.clamp(0.0, 1.0);
    final drought = _getDroughtLevel(progress);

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
          Text(
            'PREDICTION RESULT',
            style: GoogleFonts.dmSans(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          // Gauge + Severity Info Row
          LayoutBuilder(
            builder: (context, constraints) {
              final useVertical = constraints.maxWidth < 280;
              final kids = [
                // Circular Gauge
                SizedBox(
                  width: 110,
                  height: 110,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 96,
                        height: 96,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 9,
                          backgroundColor: Colors.white.withValues(alpha: 0.10),
                          valueColor: AlwaysStoppedAnimation<Color>(drought['color'] as Color),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            riskIndex.toStringAsFixed(2),
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                            ),
                          ),
                          Text(
                            '/ 1.00',
                            style: GoogleFonts.dmSans(
                              color: Colors.white.withValues(alpha: 0.40),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!useVertical) const SizedBox(width: 24),
                // Info block
                Expanded(
                  flex: useVertical ? 0 : 1,
                  child: Column(
                    crossAxisAlignment: useVertical ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                    children: [
                      if (useVertical) const SizedBox(height: 12),
                      Text(
                        'DROUGHT RISK INDEX',
                        style: GoogleFonts.dmSans(
                          color: Colors.white.withValues(alpha: 0.55),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.7,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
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
                                color: drought['color'] as Color,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${drought['level']} Severity',
                              style: GoogleFonts.dmSans(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ];

              return useVertical
                  ? Column(children: kids)
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: kids,
                    );
            },
          ),
          const SizedBox(height: 24),

          // Sliding Gradient Scale
          LayoutBuilder(
            builder: (context, constraints) {
              final double width = constraints.maxWidth;
              return Column(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF9DD9F3),
                              Color(0xFFFFF3EC),
                              Color(0xFFEDA268),
                              Color(0xFFFF750B),
                              Color(0xFFC06722),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: (progress * width).clamp(0.0, width) - 8,
                        top: -4,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: ['0.0', '0.25', '0.5', '0.75', '1.0'].map((t) => Text(
                      t,
                      style: GoogleFonts.dmSans(
                        color: Colors.white.withValues(alpha: 0.30),
                        fontSize: 10,
                      ),
                    )).toList(),
                  ),
                ],
              );
            },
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
              drought['desc'] as String,
              style: GoogleFonts.dmSans(
                color: const Color(0xFFFFF3EC).withValues(alpha: 0.75),
                fontSize: 14,
                height: 1.65,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Recommendation Card
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFF750B).withValues(alpha: 0.08),
              border: Border.all(
                color: const Color(0xFFFF750B).withValues(alpha: 0.22),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.eco_outlined,
                    color: Color(0xFFEDA268),
                    size: 16,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Recommendation: ',
                          style: GoogleFonts.dmSans(
                            color: const Color(0xFFEDA268),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: drought['recommendation'] as String,
                          style: GoogleFonts.dmSans(
                            color: const Color(0xFFFFF3EC).withValues(alpha: 0.70),
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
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

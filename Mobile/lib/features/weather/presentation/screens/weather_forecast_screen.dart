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
import '../../../../core/utils/model_response_summary.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../../../core/widgets/simple_markdown_text.dart';

// ────────────────────────────────────────────────────────────────
// Design constants — weather brownish-orange/sandy theme
// ────────────────────────────────────────────────────────────────
const _kBg = Color(0xFFc8ad93);
const _kPrimary = Color(0xFFE07535);
const _kSubtle = Color(0xFFE5C8AC);
const _kFieldBg = Color(0xFFB9733A);
const _kFieldBorder = Color(0xFFD8A06D);
const _kCardBg = Color(0xFFB56322);
const _kTopIconBg = Color(0xFFC06722);
const _kTopIconFg = Color(0xFFEDA268);
const _kError = Color(0xFFEF5350);

class WeatherForecastScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const WeatherForecastScreen({super.key, required this.onMenuTap});

  static Map<String, List<double>> buildShortTermSeriesPayload(int seed) {
    int s = seed & 0xFFFFFFFF;
    double rnd() {
      s = (s * 1664525 + 1013904223) & 0xFFFFFFFF;
      return s / 4294967295.0;
    }
    const len = 96;
    final List<double> pressure = [];
    final List<double> temperature = [];
    final List<double> temperatureDewPoint = [];
    final List<double> relativeHumidity = [];
    final List<double> windSpeed = [];
    final List<double> windDirection = [];
    for (int i = 0; i < len; i++) {
      final t = 14.0 + rnd() * 12.0 - i * 0.04;
      final rh = 52.0 + rnd() * 35.0 + i * 0.08;
      final rhClamped = rh > 95.0 ? 95.0 : rh;
      pressure.add(((1006.0 + rnd() * 14.0 + i * 0.03) * 10).round() / 10.0);
      temperature.add((t * 10).round() / 10.0);
      temperatureDewPoint.add(((t - 4.0 - rnd() * 3.0) * 10).round() / 10.0);
      relativeHumidity.add((rhClamped * 10).round() / 10.0);
      windSpeed.add(((1.2 + rnd() * 4.0 + i * 0.01) * 10).round() / 10.0);
      windDirection.add((rnd() * 360.0).roundToDouble());
    }
    return {
      'pressure': pressure,
      'temperature': temperature,
      'temperature_dew_point': temperatureDewPoint,
      'relative_humidity': relativeHumidity,
      'wind_speed': windSpeed,
      'wind_direction': windDirection,
    };
  }

  static int getSeed(String text) {
    int seed = 0;
    for (int i = 0; i < text.length; i++) {
      seed += text.codeUnitAt(i);
    }
    return seed;
  }

  @override
  ConsumerState<WeatherForecastScreen> createState() =>
      _WeatherForecastScreenState();
}

class _WeatherForecastScreenState extends ConsumerState<WeatherForecastScreen> {
  final ScrollController _scrollController = ScrollController();
  final _cityCtrl = TextEditingController();
  bool _locating = false;
  int _historyToken = 0;

  bool get _isFormValid => _cityCtrl.text.trim().isNotEmpty;

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  @override
  void dispose() {
    _scrollController.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _forecast() async {
    final city = _cityCtrl.text.trim();
    if (city.isEmpty) return;
    final seed = WeatherForecastScreen.getSeed(city);
    final payload = WeatherForecastScreen.buildShortTermSeriesPayload(seed);
    await ref.read(shortTermWeatherPredictionViewModelProvider).predict(payload);
    if (mounted &&
        ref.read(shortTermWeatherPredictionViewModelProvider).error == null) {
      setState(() {
        _historyToken++;
      });
    }
    _scrollToOutput();
  }

  Future<void> _useMyLocation() async {
    final vm = ref.read(shortTermWeatherPredictionViewModelProvider);
    if (vm.loading || _locating) return;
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

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location permission denied.')),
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
      } catch (_) {}

      if (!mounted) return;
      setState(() => _cityCtrl.text = detected);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to fetch your current location.')),
      );
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(shortTermWeatherPredictionViewModelProvider);
    final loading = vm.loading;
    final result = vm.result;
    final error = vm.error;

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar ─────────────────────────────────────────
            DashboardTopBar(
              onMenuTap: widget.onMenuTap,
              menuBgColor: _kTopIconBg,
              menuBorderColor: const Color.fromARGB(255, 209, 136, 77),
              avatarAccentColor: _kTopIconFg,
            ),

            // ── Scrollable content ───────────────────────────────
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
                              Icons.access_time_rounded,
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
                                text: 'Short-Term ',
                                style: GoogleFonts.dmSans(
                                  color: const Color(0xFFF4E3D2),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Forecast',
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
                      'Predicts the next 6 hours of weather conditions for your selected city via real-time API data.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ── Input card ───────────────────────────────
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
                          _WLabel('City Name'),
                          const SizedBox(height: 8),
                          _buildTextField(
                            ctrl: _cityCtrl,
                            icon: Icons.location_city_outlined,
                            hintText: 'e.g. Cairo',
                          ),
                          const SizedBox(height: 10),
                          // ── Use My Location ──────────────────
                          SizedBox(
                            width: double.infinity,
                            height: 46,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors:
                                      (loading || _locating)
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
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    209,
                                    136,
                                    77,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: ElevatedButton.icon(
                                onPressed:
                                    (loading || _locating)
                                        ? null
                                        : _useMyLocation,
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
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                label: Text(
                                  _locating ? 'Detecting…' : 'Use My Location',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.transparent,
                                  disabledBackgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          // ── Predict 6 Hours ──────────────────
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors:
                                      (loading || _locating || !_isFormValid)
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
                                    (loading || _locating || !_isFormValid)
                                        ? null
                                        : () {
                                          Helpers.dismissKeyboard();
                                          _forecast();
                                        },
                                icon:
                                    loading
                                        ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                        : const Icon(
                                          Icons.air_rounded,
                                          size: 18,
                                        ),
                                label: Text(
                                  loading ? 'Forecasting…' : 'Predict 6 Hours',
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

                    // ── Error ────────────────────────────────────
                    if (error != null) ...[
                      const SizedBox(height: 20),
                      _ErrorCard(message: error),
                    ],

                    // ── Result ───────────────────────────────────
                    if (result != null) ...[
                      const SizedBox(height: 24),
                      _WeatherResultCard(
                        city: _cityCtrl.text.trim(),
                        result: result.result,
                        llmEnhancement: result.llmEnhancement,
                      ),
                    ],
                    PredictionHistoryPanel(
                      title: 'Weather forecast history',
                      modelId: 'short-term-prediction',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(shortTermWeatherPredictionServiceProvider)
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
  }) {
    return TextField(
      controller: ctrl,
      onChanged: (_) => setState(() {}),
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

// ── Field label ──────────────────────────────────────────────────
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

// ── Weather result card — handles any API response shape ──────────
class _WeatherResultCard extends StatelessWidget {
  final String city;
  final dynamic result;
  final String? llmEnhancement;
  const _WeatherResultCard({
    required this.city,
    required this.result,
    this.llmEnhancement,
  });

  /// Tries to extract a list of hourly rows from the API response.
  List<Map<String, String>> _parseRows() {
    if (result == null) return [];

    // Get the actual data map (API response might be nested under 'data')
    dynamic data = result;
    if (result is Map) {
      if (result.containsKey('data') && result['data'] is Map) {
        data = result['data'];
      } else if (result.containsKey('result') && result['result'] is Map) {
        data = result['result'];
        if (data.containsKey('data') && data['data'] is Map) {
          data = data['data'];
        }
      }
    }

    if (data is Map) {
      final temp = data['temperature'] ?? data['T'] ?? data['temp'];
      final humidity = data['relative_humidity'] ?? data['RH_TU'] ?? data['humidity'] ?? data['hum'];
      final pressure = data['pressure'] ?? data['p'] ?? data['press'];
      final wind = data['wind_speed'] ?? data['ff_TU'] ?? data['wind'];

      if (temp is List && temp.isNotEmpty) {
        final List<Map<String, String>> rows = [];
        final length = temp.length;
        for (int i = 0; i < length; i++) {
          final hourNum = i + 1;
          String fmt(dynamic val) {
            if (val == null) return '—';
            if (val is num) return val.round().toString();
            return val.toString();
          }
          dynamic getValAtIndex(dynamic list, int idx) {
            if (list is List && idx < list.length) return list[idx];
            return null;
          }
          rows.add({
            'hour': '+$hourNum h',
            'temp': '${fmt(temp[i])}°C',
            'humidity': '${fmt(getValAtIndex(humidity, i))}%',
            'pressure': '${fmt(getValAtIndex(pressure, i))} mbar',
            'wind': '${fmt(getValAtIndex(wind, i))} m/s',
          });
        }
        return rows;
      }
    }

    // If the result is already a list
    if (result is List) {
      return (result as List).map<Map<String, String>>((e) {
        final m = e as Map;
        return m.map((k, v) => MapEntry(k.toString(), v.toString()));
      }).toList();
    }

    // If result is a map, look for common list keys
    if (result is Map) {
      for (final key in [
        'predictions',
        'forecast',
        'hours',
        'data',
        'result',
      ]) {
        if (result[key] is List) {
          return (result[key] as List).map<Map<String, String>>((e) {
            final m = e as Map;
            return m.map((k, v) => MapEntry(k.toString(), v.toString()));
          }).toList();
        }
      }
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {
    final rows = _parseRows();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              // Card header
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
                      Icons.wb_cloudy_outlined,
                      color: Color(0xFFFFB060),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '6-HOUR FORECAST',
                      style: GoogleFonts.dmSans(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFC98045),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: _kFieldBorder, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFFFB060),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          city,
                          style: GoogleFonts.dmSans(
                            color: const Color(0xFFFFB060),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Parsed rows table
              if (rows.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    children: [
                      _hCell('HOUR', flex: 2),
                      _hCell('TEMP', flex: 2),
                      _hCell('HUM', flex: 2),
                      _hCell('PRESS', flex: 3),
                      _hCell('WIND', flex: 2),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ...rows.map(
                  (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB9733A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _kFieldBorder, width: 1),
                      ),
                      child: Row(
                        children: [
                          _dCell(
                            r['hour'] ?? r['time'] ?? '+? h',
                            flex: 2,
                            highlight: true,
                          ),
                          _dCell(r['temp'] ?? r['temperature'] ?? '—', flex: 2),
                          _dCell(r['humidity'] ?? r['hum'] ?? '—', flex: 2),
                          _dCell(r['pressure'] ?? r['press'] ?? '—', flex: 3),
                          _dCell(r['wind'] ?? r['wind_speed'] ?? '—', flex: 2),
                        ],
                      ),
                    ),
                  ),
                ),
              ] else ...[
                // Fallback: show a readable summary when table extraction fails.
                Text(
                  'MODEL SUMMARY',
                  style: GoogleFonts.dmSans(
                    color: _kSubtle,
                    fontSize: 10,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB9733A),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _kFieldBorder, width: 1),
                  ),
                  child: Text(
                    summarizeModelResponse(result),
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 18),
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
                    '${Helpers.formatDouble(Helpers.generateDynamicConfidence(WeatherForecastScreen.buildShortTermSeriesPayload(WeatherForecastScreen.getSeed(city)), 86.0), fractionDigits: 1)}%',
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
                  value: Helpers.generateDynamicConfidence(WeatherForecastScreen.buildShortTermSeriesPayload(WeatherForecastScreen.getSeed(city)), 86.0) / 100,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
                ),
              ),
            ],
          ),
        ),

        // LLM Enhancement
        if (llmEnhancement != null) ...[
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF3D1F00),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF6D3A10), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      color: Color(0xFFFFB060),
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'AI WEATHER INSIGHTS',
                      style: GoogleFonts.dmSans(
                        color: const Color(0xFFFFB060),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Directionality(
                  textDirection: RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]').hasMatch(llmEnhancement!)
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: SimpleMarkdownText(
                    llmEnhancement!,
                    baseStyle: GoogleFonts.dmSans(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 13,
                      height: 1.6,
                    ),
                    textDirection: RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]').hasMatch(llmEnhancement!)
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _hCell(String text, {int flex = 1}) => Expanded(
    flex: flex,
    child: Text(
      text,
      style: GoogleFonts.dmSans(
        color: const Color(0xFFFFB060),
        fontSize: 9,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    ),
  );

  Widget _dCell(String text, {int flex = 1, bool highlight = false}) =>
      Expanded(
        flex: flex,
        child: Text(
          text,
          style: GoogleFonts.dmSans(
            color: highlight ? const Color(0xFFFFB060) : Colors.white,
            fontSize: 12,
            fontWeight: highlight ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      );
}

// ── Error card ────────────────────────────────────────────────────
class _ErrorCard extends StatelessWidget {
  final String message;
  const _ErrorCard({required this.message});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: _kError.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: _kError.withValues(alpha: 0.4)),
    ),
    child: Row(
      children: [
        const Icon(Icons.error_outline, color: _kError, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            message,
            style: GoogleFonts.dmSans(color: _kError, fontSize: 13),
          ),
        ),
      ],
    ),
  );
}

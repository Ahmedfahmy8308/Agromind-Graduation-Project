/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:agromind/dependency_injection.dart';
import '../viewmodels/farm_energy_consumption_view_model.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../../../core/widgets/simple_markdown_text.dart';

const _kBg = Color(0xFF977A6C);
const _kPrimary = Color(0xFFC9A47F);
const _kSubtle = Color(0xFFD2BCA8);
const _kNavText = Color(0xFFE8DCCF);
const _kFieldBg = Color(0xFF7E5743);
const _kFieldBorder = Color(0xFF9A735E);
const _kCardGradientA = Color(0xFF855A45);
const _kCardGradientB = Color(0xFF7A523F);

class FarmEnergyConsumptionScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const FarmEnergyConsumptionScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<FarmEnergyConsumptionScreen> createState() =>
      _FarmEnergyConsumptionScreenState();
}

class _ConsumptionMeasurement {
  final DateTime time;
  final TextEditingController z1;
  final TextEditingController z2;
  final TextEditingController z3;
  final TextEditingController temp;
  final TextEditingController humidity;
  final TextEditingController wind;

  _ConsumptionMeasurement({
    required this.time,
    required this.z1,
    required this.z2,
    required this.z3,
    required this.temp,
    required this.humidity,
    required this.wind,
  });

  void dispose() {
    z1.dispose();
    z2.dispose();
    z3.dispose();
    temp.dispose();
    humidity.dispose();
    wind.dispose();
  }
}

class _FarmEnergyConsumptionScreenState
    extends ConsumerState<FarmEnergyConsumptionScreen> {
  final ScrollController _scrollController = ScrollController();
  late List<_ConsumptionMeasurement> _rows;
  bool _showAllRows = false;
  int _historyToken = 0;

  List<_ConsumptionMeasurement> get _activeRows {
    if (_rows.isEmpty) return const [];
    if (_showAllRows || _rows.length <= 7) return _rows;
    return _rows.sublist(_rows.length - 7);
  }

  List<ConsumptionRowInput> get _activeRowInputs {
    return _rows
        .map(
          (r) => ConsumptionRowInput(
            z1: r.z1.text.trim(),
            z2: r.z2.text.trim(),
            z3: r.z3.text.trim(),
            temp: r.temp.text.trim(),
            humidity: r.humidity.text.trim(),
            wind: r.wind.text.trim(),
            time: r.time,
          ),
        )
        .toList();
  }

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  @override
  void initState() {
    super.initState();
    _rows = _buildInitialRows();
  }

  void _ensureRowsInitialized() {
    try {
      _rows.length;
    } catch (_) {
      _rows = _buildInitialRows();
    }
  }

  @override
  void dispose() {
    try {
      for (final row in _rows) {
        row.dispose();
      }
    } catch (_) {
      // State can survive hot reload without rerunning initState.
    }
    _scrollController.dispose();
    super.dispose();
  }

  List<_ConsumptionMeasurement> _buildInitialRows() {
    final List<_ConsumptionMeasurement> data = [];
    final start = DateTime(2026, 3, 11, 1);

    for (int i = 0; i < 24; i++) {
      final t = start.add(Duration(hours: i));

      data.add(
        _ConsumptionMeasurement(
          time: t,
          z1: TextEditingController(),
          z2: TextEditingController(),
          z3: TextEditingController(),
          temp: TextEditingController(),
          humidity: TextEditingController(),
          wind: TextEditingController(),
        ),
      );

      _seedConsumptionMeasurement(data.last, i);
    }

    return data;
  }

  void _seedConsumptionMeasurement(_ConsumptionMeasurement row, int index) {
    row.z1.text = (8.4 + (index * 0.12) + ((index % 4) * 0.08)).toStringAsFixed(
      2,
    );
    row.z2.text = (7.6 + (index * 0.10) + ((index % 3) * 0.07)).toStringAsFixed(
      2,
    );
    row.z3.text = (6.9 + (index * 0.09) + ((index % 5) * 0.05)).toStringAsFixed(
      2,
    );
    row.temp.text = (23 + (index % 6)).toString();
    row.humidity.text = (52 + (index % 10)).toString();
    row.wind.text = (2.1 + ((index % 6) * 0.2)).toStringAsFixed(1);
  }

  String _formatDateTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }

  void _resetRows() {
    _ensureRowsInitialized();
    for (int i = 0; i < _rows.length; i++) {
      _seedConsumptionMeasurement(_rows[i], i);
    }
    ref.read(farmEnergyConsumptionViewModelProvider.notifier).clearForecast();
    setState(() {});
  }

  Future<void> _predict() async {
    _ensureRowsInitialized();
    final activeRows = _activeRows;
    if (activeRows.isEmpty) return;
    final didPredict = await ref
        .read(farmEnergyConsumptionViewModelProvider.notifier)
        .predict(_activeRowInputs);
    if (!mounted || !didPredict) return;
    setState(() {
      _historyToken++;
    });
    _scrollToOutput();
  }

  @override
  Widget build(BuildContext context) {
    _ensureRowsInitialized();
    final consumptionState = ref.watch(farmEnergyConsumptionViewModelProvider);
    final isFormValid = ref
        .read(farmEnergyConsumptionViewModelProvider.notifier)
        .validateRows(_activeRowInputs);
    final latest = _activeRows.isNotEmpty ? _activeRows.last : null;
    final hiddenRows = (_rows.length - 7).clamp(0, _rows.length);
    final visibleRows = _showAllRows ? _rows : _rows.skip(hiddenRows).toList();

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            DashboardTopBar(
              onMenuTap: widget.onMenuTap,
              menuBgColor: _kFieldBg,
              menuBorderColor: _kFieldBorder,
              avatarAccentColor: Colors.white,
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
                              stops: [0.0, 0.7, 1.0],
                              colors: [
                                Color(0xFF543419),
                                Color(0xFF98775C),
                                Color(0xFFBC9A7E),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.monitor_heart_outlined,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Farm Energy Consumption ',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.white,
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
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Edit consumption values and predict the next total load using the latest zone readings.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [_kCardGradientA, _kCardGradientB],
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
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isCompact = constraints.maxWidth < 560;

                              final titleBlock = Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'LAST 24 MEASUREMENTS',
                                    style: GoogleFonts.dmSans(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Start with 7 rows, then expand to all 24 rows when needed.',
                                    style: GoogleFonts.dmSans(
                                      color: _kSubtle,
                                      fontSize: 11,
                                      height: 1.35,
                                    ),
                                  ),
                                ],
                              );

                              final controls = Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _TopMiniButton(
                                    label:
                                        consumptionState.includeWeather
                                            ? 'Hide Weather'
                                            : 'Show Weather',
                                    icon:
                                        consumptionState.includeWeather
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                    active: consumptionState.includeWeather,
                                    onTap:
                                        () => ref
                                            .read(
                                              farmEnergyConsumptionViewModelProvider
                                                  .notifier,
                                            )
                                            .setIncludeWeather(
                                              !consumptionState.includeWeather,
                                            ),
                                  ),
                                  const SizedBox(width: 8),
                                  _TopMiniButton(
                                    label: 'Reset',
                                    icon: Icons.refresh_rounded,
                                    active: false,
                                    onTap: _resetRows,
                                  ),
                                ],
                              );

                              if (isCompact) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    titleBlock,
                                    const SizedBox(height: 10),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: controls,
                                    ),
                                  ],
                                );
                              }

                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: titleBlock),
                                  const SizedBox(width: 12),
                                  controls,
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 14),

                          Container(
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF7A523F,
                              ).withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _kFieldBorder.withValues(alpha: 0.35),
                              ),
                            ),
                            child: Column(
                              children: [
                                _MeasurementsHeader(
                                  showWeather: consumptionState.includeWeather,
                                ),
                                GestureDetector(
                                  onTap:
                                      () => setState(
                                        () => _showAllRows = !_showAllRows,
                                      ),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    color: const Color(
                                      0xFF6E4A37,
                                    ).withValues(alpha: 0.45),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          _showAllRows
                                              ? Icons.keyboard_arrow_up_rounded
                                              : Icons
                                                  .keyboard_arrow_down_rounded,
                                          color: _kSubtle,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          _showAllRows
                                              ? 'Show only 7 rows'
                                              : 'Show all 24 rows ($hiddenRows hidden)',
                                          style: GoogleFonts.dmSans(
                                            color: _kSubtle,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: visibleRows.length,
                                  itemBuilder: (context, index) {
                                    final row = visibleRows[index];
                                    final isPredictionTarget =
                                        row == _rows.last;
                                    return _MeasurementRow(
                                      row: row,
                                      showWeather:
                                          consumptionState.includeWeather,
                                      predictionTarget: isPredictionTarget,
                                      formatDateTime: _formatDateTime,
                                      onInputChanged: () => setState(() {}),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final tileHeight =
                                  constraints.maxWidth < 360 ? 90.0 : 96.0;
                              return GridView.count(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio:
                                    (constraints.maxWidth / 2) / tileHeight,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  _SummaryStat(
                                    title: 'ZONE 1',
                                    value: '${latest?.z1.text ?? '--'} kW',
                                  ),
                                  _SummaryStat(
                                    title: 'ZONE 2',
                                    value: '${latest?.z2.text ?? '--'} kW',
                                  ),
                                  _SummaryStat(
                                    title: 'ZONE 3',
                                    value: '${latest?.z3.text ?? '--'} kW',
                                  ),
                                  _SummaryStat(
                                    title: 'TOTAL',
                                    value:
                                        '${_latestTotal(latest).toStringAsFixed(2)} kW',
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 18),

                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  stops: const [0.0, 0.7, 1.0],
                                  colors: (consumptionState.loading || !isFormValid)
                                      ? [
                                          const Color(0xFF543419).withValues(alpha: 0.45),
                                          const Color(0xFF98775C).withValues(alpha: 0.4),
                                          const Color(0xFFBC9A7E).withValues(alpha: 0.35),
                                        ]
                                      : const [
                                          Color(0xFF543419),
                                          Color(0xFF98775C),
                                          Color(0xFFBC9A7E),
                                        ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: (consumptionState.loading || !isFormValid)
                                      ? _kPrimary.withValues(alpha: 0.45)
                                      : Colors.transparent,
                                ),
                              ),
                              child: ElevatedButton.icon(
                                onPressed: (consumptionState.loading || !isFormValid)
                                    ? null
                                    : () {
                                        Helpers.dismissKeyboard();
                                        _predict();
                                      },
                                icon: consumptionState.loading
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.monitor_heart_outlined,
                                        size: 18,
                                      ),
                                label: Text(
                                  consumptionState.loading
                                      ? 'Predicting…'
                                      : 'Generate Forecast',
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
                          if (!isFormValid) ...[
                            const SizedBox(height: 12),
                            Center(
                              child: Text(
                                'Invalid inputs detected.\n'
                                'Zones: ≥ 0 kW. Weather (if shown): Temp (0 - 50 °C), Humid (0 - 100%), Wind (≥ 0 m/s).',
                                style: GoogleFonts.dmSans(
                                  color: const Color(0xFFF87171),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (consumptionState.result != null &&
                        consumptionState.predictedAt != null) ...[
                      const SizedBox(height: 24),
                      _ConsumptionResultCard(
                        prediction: consumptionState.result!,
                        predictedAt: consumptionState.predictedAt!,
                        zone1: latest?.z1.text ?? '--',
                        zone2: latest?.z2.text ?? '--',
                        zone3: latest?.z3.text ?? '--',
                        temp: latest?.temp.text ?? '--',
                        includeWeather: consumptionState.includeWeather,
                        confidence: consumptionState.confidence ?? 89.4,
                        llmEnhancement: consumptionState.llmEnhancement,
                      ),
                    ],
                    PredictionHistoryPanel(
                      title: 'Farm energy consumption history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(energyConsumptionServiceProvider)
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

  double _latestTotal(_ConsumptionMeasurement? latest) {
    if (latest == null) return 0;
    final z1 = double.tryParse(latest.z1.text) ?? 0;
    final z2 = double.tryParse(latest.z2.text) ?? 0;
    final z3 = double.tryParse(latest.z3.text) ?? 0;
    return z1 + z2 + z3;
  }
}

class _TopMiniButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _TopMiniButton({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color:
              active
                  ? _kPrimary.withValues(alpha: 0.15)
                  : _kFieldBg.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:
                active
                    ? _kPrimary.withValues(alpha: 0.45)
                    : _kFieldBorder.withValues(alpha: 0.8),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 12, color: _kSubtle),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: _kSubtle,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MeasurementsHeader extends StatelessWidget {
  final bool showWeather;
  const _MeasurementsHeader({required this.showWeather});

  @override
  Widget build(BuildContext context) {
    final cells = <Widget>[
      _headerCell('DATETIME', flex: showWeather ? 22 : 34),
      _headerCell('ZONE 1 (kW)', flex: showWeather ? 12 : 22),
      _headerCell('ZONE 2 (kW)', flex: showWeather ? 12 : 22),
      _headerCell('ZONE 3 (kW)', flex: showWeather ? 12 : 22),
    ];
    if (showWeather) {
      cells.addAll([
        _headerCell('TEMP (C)', flex: 11),
        _headerCell('HUMIDITY (%)', flex: 12),
        _headerCell('WIND (M/S)', flex: 10),
      ]);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF6B4432),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        border: Border(
          bottom: BorderSide(color: _kFieldBorder.withValues(alpha: 0.5)),
        ),
      ),
      child: Row(children: cells),
    );
  }

  Widget _headerCell(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          color: _kSubtle,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _MeasurementRow extends StatelessWidget {
  final _ConsumptionMeasurement row;
  final bool showWeather;
  final bool predictionTarget;
  final String Function(DateTime) formatDateTime;
  final VoidCallback onInputChanged;

  const _MeasurementRow({
    required this.row,
    required this.showWeather,
    required this.predictionTarget,
    required this.formatDateTime,
    required this.onInputChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cells = <Widget>[
      Expanded(
        flex: showWeather ? 22 : 34,
        child: Row(
          children: [
            Expanded(
              child: Text(
                formatDateTime(row.time),
                style: GoogleFonts.dmSans(color: _kNavText, fontSize: 11),
              ),
            ),
            if (predictionTarget)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _kPrimary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'PREDICT',
                  style: GoogleFonts.dmSans(
                    color: _kPrimary,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
      ),
      _cellInput(row.z1, flex: showWeather ? 12 : 22),
      _cellInput(row.z2, flex: showWeather ? 12 : 22),
      _cellInput(row.z3, flex: showWeather ? 12 : 22),
    ];

    if (showWeather) {
      cells.addAll([
        _cellInput(row.temp, flex: 11, enabled: true),
        _cellInput(row.humidity, flex: 12, enabled: true),
        _cellInput(row.wind, flex: 10, enabled: true),
      ]);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color:
            predictionTarget
                ? const Color(0xFF8A6450).withValues(alpha: 0.5)
                : Colors.transparent,
        border: Border(
          bottom: BorderSide(color: _kFieldBorder.withValues(alpha: 0.24)),
        ),
      ),
      child: Row(children: cells),
    );
  }

  Widget _cellInput(
    TextEditingController ctrl, {
    required int flex,
    bool enabled = true,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: SizedBox(
          height: 24,
          child: TextField(
            controller: ctrl,
            enabled: enabled,
            onChanged: (_) => onInputChanged(),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: GoogleFonts.dmSans(
              color: enabled ? Colors.white : _kSubtle.withValues(alpha: 0.7),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'e.g.',
              hintStyle: GoogleFonts.dmSans(
                color: _kSubtle.withValues(alpha: 0.6),
                fontSize: 10,
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 4,
                vertical: 6,
              ),
              filled: true,
              fillColor:
                  enabled
                      ? const Color(0xFF6E4A37).withValues(alpha: 0.9)
                      : const Color(0xFF6E4A37).withValues(alpha: 0.45),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7),
                borderSide: BorderSide(
                  color: _kFieldBorder.withValues(alpha: 0.55),
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7),
                borderSide: BorderSide(
                  color: _kFieldBorder.withValues(alpha: 0.55),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7),
                borderSide: BorderSide(
                  color: _kPrimary.withValues(alpha: 0.9),
                  width: 1.1,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(7),
                borderSide: BorderSide(
                  color: _kFieldBorder.withValues(alpha: 0.25),
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryStat({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF5C3A2B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _kFieldBorder.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: GoogleFonts.dmSans(
              color: _kSubtle,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ConsumptionResultCard extends StatelessWidget {
  final double prediction;
  final DateTime predictedAt;
  final String zone1;
  final String zone2;
  final String zone3;
  final String temp;
  final bool includeWeather;
  final double confidence;
  final String? llmEnhancement;

  const _ConsumptionResultCard({
    required this.prediction,
    required this.predictedAt,
    required this.zone1,
    required this.zone2,
    required this.zone3,
    required this.temp,
    required this.includeWeather,
    required this.confidence,
    this.llmEnhancement,
  });

  String _formatRequestTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF855A45),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF9A735E), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PREDICTION RESULT',
            style: GoogleFonts.dmSans(
              color: const Color(0xFFC9A47F),

              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: prediction.toStringAsFixed(2),
                            style: GoogleFonts.dmSans(
                              color: _kPrimary,
                              fontSize: 44,
                              fontWeight: FontWeight.w700,
                              height: 1.0,
                            ),
                          ),
                          TextSpan(
                            text: ' kW',
                            style: GoogleFonts.dmSans(
                              color: _kSubtle,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Predicted Farm Consumption output — ${_formatRequestTime(predictedAt)}',
                      style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ResultChip(label: 'Zone 1 (latest)', value: '$zone1 kW'),
              _ResultChip(label: 'Zone 2 (latest)', value: '$zone2 kW'),
              _ResultChip(label: 'Zone 3 (latest)', value: '$zone3 kW'),
              if (includeWeather)
                _ResultChip(label: 'Temperature', value: '$temp C'),
            ],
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
          if (llmEnhancement != null && llmEnhancement!.isNotEmpty) ...[
            const Divider(color: Colors.white10, height: 24),
            Text(
              'AI INSIGHTS',
              style: GoogleFonts.dmSans(
                color: const Color(0xFFC9A47F),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.3,
              ),
            ),
            const SizedBox(height: 8),
            SimpleMarkdownText(
              llmEnhancement!,
              baseStyle: GoogleFonts.dmSans(
                color: const Color(0xFFD2BCA8),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ResultChip extends StatelessWidget {
  final String label;
  final String value;

  const _ResultChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF5C3A2B),
        borderRadius: BorderRadius.circular(8),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
            ),
            TextSpan(
              text: value,
              style: GoogleFonts.dmSans(
                color: _kPrimary,

                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

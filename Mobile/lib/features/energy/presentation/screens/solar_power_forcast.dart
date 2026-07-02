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
import '../viewmodels/energy_monitoring_view_model.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../../../core/widgets/simple_markdown_text.dart';

const _kBg = Color(0xFF977a6c);
const _kPrimary = Color(0xFFC9A47F);
const _kSubtle = Color(0xFFD2BCA8);
const _kNavText = Color(0xFFE8DCCF);
const _kFieldBg = Color(0xFF7E5743);
const _kFieldBorder = Color(0xFF9A735E);
const _kCardGradientA = Color(0xFF855A45);
const _kCardGradientB = Color(0xFF7A523F);

class SolarPowerForcast extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const SolarPowerForcast({super.key, required this.onMenuTap});

  @override
  ConsumerState<SolarPowerForcast> createState() => _SolarPowerForcastState();
}

class _SolarPowerForcastState extends ConsumerState<SolarPowerForcast> {
  final ScrollController _scrollController = ScrollController();
  int _historyToken = 0;

  static const _plants = ['Plant_1', 'Plant_2', 'Plant_3'];

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  String _formatDateTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final hh = dt.hour.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:00';
  }

  void _resetRows() {
    ref.read(SolarPowerForcastViewModelProvider.notifier).resetRows();
    setState(() {});
  }

  Future<void> _forecast() async {
    final viewModel = ref.read(SolarPowerForcastViewModelProvider.notifier);
    final activeRowInputs = viewModel.activeRowInputs;
    if (activeRowInputs.isEmpty) return;
    final didForecast = await viewModel.forecast(activeRowInputs);
    if (!mounted || !didForecast) return;
    setState(() {
      _historyToken++;
    });
    _scrollToOutput();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(SolarPowerForcastViewModelProvider);
    final activeRowInputs = viewModel.activeRowInputs;
    final isFormValid = viewModel.validateRows(activeRowInputs);
    final hiddenRows = (viewModel.rows.length - 7).clamp(
      0,
      viewModel.rows.length,
    );
    final visibleRows =
        viewModel.showAllRows
            ? viewModel.rows
            : viewModel.rows.skip(hiddenRows).toList();
    final latest = viewModel.rows.isNotEmpty ? viewModel.rows.last : null;
    final canForecast = !viewModel.loading && isFormValid;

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
                              Icons.solar_power_outlined,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Solar Power ',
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
                      'Provide 24 hours of solar sensor readings — the last row\'s DC Power is predicted automatically.',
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
                                    '24-HOUR SENSOR DATA',
                                    style: GoogleFonts.dmSans(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Highlighted row = prediction target · Edit any cell as needed',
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
                                  SizedBox(
                                    width: 115,
                                    height: 36,
                                    child: _buildDropdown(
                                      value: viewModel.plantId,
                                      items: _plants,
                                      onChanged: (v) {
                                        if (v == null) return;
                                        ref
                                            .read(
                                              SolarPowerForcastViewModelProvider
                                                  .notifier,
                                            )
                                            .setPlantId(v);
                                      },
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
                                const _SolarInputHeader(),
                                GestureDetector(
                                  onTap:
                                      () =>
                                          viewModel.showAllRows =
                                              !viewModel.showAllRows,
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
                                          viewModel.showAllRows
                                              ? Icons.keyboard_arrow_up_rounded
                                              : Icons
                                                  .keyboard_arrow_down_rounded,
                                          color: _kSubtle,
                                          size: 14,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          viewModel.showAllRows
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
                                    final isTargetRow =
                                        row == viewModel.rows.last;
                                    return _SolarMeasurementRow(
                                      row: row,
                                      isPredictionTarget: isTargetRow,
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
                                crossAxisCount: 3,
                                crossAxisSpacing: 5,
                                mainAxisSpacing: 10,
                                childAspectRatio:
                                    (constraints.maxWidth / 3) / tileHeight,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  _SummaryStat(
                                    title: 'IRRADIATION',
                                    value:
                                        '${latest?.irradiation.text.trim().isNotEmpty == true ? latest!.irradiation.text.trim() : '--'} W/m²',
                                  ),
                                  _SummaryStat(
                                    title: 'AMBIENT TEMP',
                                    value:
                                        '${latest?.ambientTemp.text.trim().isNotEmpty == true ? latest!.ambientTemp.text.trim() : '--'} C',
                                  ),
                                  _SummaryStat(
                                    title: 'MODULE TEMP',
                                    value:
                                        '${latest?.moduleTemp.text.trim().isNotEmpty == true ? latest!.moduleTemp.text.trim() : '--'} C',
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
                                  colors:
                                      canForecast
                                          ? const [
                                            Color(0xFF543419),
                                            Color(0xFF98775C),
                                            Color(0xFFBC9A7E),
                                          ]
                                          : [
                                            const Color(
                                              0xFF543419,
                                            ).withValues(alpha: 0.45),
                                            const Color(
                                              0xFF98775C,
                                            ).withValues(alpha: 0.4),
                                            const Color(
                                              0xFFBC9A7E,
                                            ).withValues(alpha: 0.35),
                                          ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color:
                                      canForecast
                                          ? Colors.transparent
                                          : _kPrimary.withValues(alpha: 0.45),
                                ),
                              ),
                              child: ElevatedButton.icon(
                                onPressed:
                                    canForecast
                                        ? () {
                                          Helpers.dismissKeyboard();
                                          _forecast();
                                        }
                                        : null,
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
                                        : const Icon(
                                          Icons.solar_power_outlined,
                                          size: 18,
                                        ),
                                label: Text(
                                  viewModel.loading
                                      ? 'Generating Forecast…'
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
                                'Irrad (0 - 1200), Ambient Temp (0 - 50 °C), Module Temp (0 - 80 °C), DC Power (≥ 0).',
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

                    if (viewModel.result != null &&
                        viewModel.forecastRequestedAt != null) ...[
                      const SizedBox(height: 24),
                      _SolarResultCard(
                        prediction: viewModel.result!,
                        plantId: viewModel.plantId,
                        requestedAt: viewModel.forecastRequestedAt!,
                        confidence: viewModel.confidence ?? 91.2,
                        llmEnhancement: viewModel.llmEnhancement,
                      ),
                    ],
                    PredictionHistoryPanel(
                      title: 'Solar power forecast history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(solarPowerForecastServiceProvider)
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

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: _kFieldBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _kFieldBorder, width: 1),
      ),
      child: Row(
        children: [
          const Icon(Icons.factory_outlined, color: _kSubtle, size: 14),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                alignment: Alignment.centerLeft,
                onChanged: onChanged,
                borderRadius: BorderRadius.circular(12),
                dropdownColor: const Color(0xFF744A38),
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: _kSubtle,
                  size: 20,
                ),
                style: GoogleFonts.dmSans(color: Colors.white, fontSize: 13),
                items:
                    items
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
              ),
            ),
          ),
        ],
      ),
    );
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
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 10),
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

class _SolarInputHeader extends StatelessWidget {
  const _SolarInputHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF6B4432),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        border: Border(
          bottom: BorderSide(color: _kFieldBorder.withValues(alpha: 0.5)),
        ),
      ),
      child: Row(
        children: [
          _headerCell('DATE_TIME', flex: 28),
          _headerCell('IRRADIATION (W/M²)', flex: 20),
          _headerCell('AMB. TEMP (C)', flex: 17),
          _headerCell('MOD. TEMP (C)', flex: 17),
          _headerCell('DC_POWER (KW)', flex: 18),
        ],
      ),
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

class _SolarMeasurementRow extends StatelessWidget {
  final SolarMeasurement row;
  final bool isPredictionTarget;
  final String Function(DateTime) formatDateTime;
  final VoidCallback onInputChanged;

  const _SolarMeasurementRow({
    required this.row,
    required this.isPredictionTarget,
    required this.formatDateTime,
    required this.onInputChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color:
            isPredictionTarget
                ? const Color(0xFF8A6450).withValues(alpha: 0.5)
                : Colors.transparent,
        border: Border(
          bottom: BorderSide(color: _kFieldBorder.withValues(alpha: 0.24)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 28,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formatDateTime(row.time),
                  style: GoogleFonts.dmSans(color: _kNavText, fontSize: 11),
                ),
                if (isPredictionTarget) ...[
                  const SizedBox(height: 3),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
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
              ],
            ),
          ),
          _cellInput(row.irradiation, flex: 20),
          _cellInput(row.ambientTemp, flex: 17),
          _cellInput(row.moduleTemp, flex: 17),
          _cellInput(
            row.dcPower,
            flex: 18,
            enabled: true,
            readOnly: isPredictionTarget,
            hintText: isPredictionTarget ? '?' : 'e.g.',
          ),
        ],
      ),
    );
  }

  Widget _cellInput(
    TextEditingController ctrl, {
    required int flex,
    bool enabled = true,
    bool readOnly = false,
    String hintText = 'e.g.',
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: SizedBox(
          height: 34,
          child: TextField(
            controller: ctrl,
            enabled: enabled,
            readOnly: readOnly,
            onChanged: (_) => onInputChanged(),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: GoogleFonts.dmSans(
              color: enabled ? Colors.white : _kSubtle.withValues(alpha: 0.8),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: GoogleFonts.dmSans(
                color: _kSubtle.withValues(alpha: 0.65),
                fontSize: 10,
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 4,
                vertical: 9,
              ),
              filled: true,
              fillColor:
                  enabled
                      ? const Color(0xFF6E4A37).withValues(alpha: 0.9)
                      : const Color(0xFF6E4A37).withValues(alpha: 0.45),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: _kFieldBorder.withValues(alpha: 0.55),
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: _kFieldBorder.withValues(alpha: 0.55),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: _kPrimary.withValues(alpha: 0.9),
                  width: 1.1,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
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
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 31 / 2,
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

class _SolarResultCard extends StatelessWidget {
  final double prediction;
  final String plantId;
  final DateTime requestedAt;
  final double confidence;
  final String? llmEnhancement;

  const _SolarResultCard({
    required this.prediction,
    required this.plantId,
    required this.requestedAt,
    required this.confidence,
    this.llmEnhancement,
  });

  String _formatRequestTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$y-$m-$d   $hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF855A45), Color(0xFF7A523F)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF9A735E), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC9A47F).withValues(alpha: 0.15),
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
            'PREDICTION RESULT',
            style: GoogleFonts.dmSans(
              color: const Color(0xFFC9A47F),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: prediction.toStringAsFixed(2),
                  style: GoogleFonts.jetBrainsMono(
                    color: const Color(0xFFC9A47F),
                    fontSize: 44,
                    fontWeight: FontWeight.w700,
                    height: 1.0,
                  ),
                ),
                TextSpan(
                  text: '  kW',
                  style: GoogleFonts.dmSans(
                    color: const Color(0xFFD2BCA8),
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Predicted DC Power output — ${_formatRequestTime(requestedAt)}',
            style: GoogleFonts.dmSans(
              color: const Color(0xFFD2BCA8),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _EChip(label: 'PLANT', value: plantId),
              _EChip(label: 'HORIZON', value: '+1 hour'),
              _EChip(label: 'OUTPUT', value: 'DC Power'),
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

class _EChip extends StatelessWidget {
  final String label;
  final String value;

  const _EChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF6E4A37),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF9A735E), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.dmSans(
              color: const Color(0xFFC9A47F),
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: _kSubtle,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

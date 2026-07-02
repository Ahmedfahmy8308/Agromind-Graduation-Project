/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../dependency_injection.dart';
import '../../../users/data/models/user_models.dart';
import '../../widgets/dashboard_top_bar.dart';

// ────────────────────────────────────────────────────────────────
// Design constants
// ────────────────────────────────────────────────────────────────
const _kBg = Color(0xFF0A1F10);
const _kCardBg = Color(0xFF0D2B1A);
const _kBorder = Color(0xFF1E4C28);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kAqua = Color(0xFF29B6F6);
const _kOrange = Color(0xFFFF8A65);
const _kYellow = Color(0xFFFFCA28);

/// Analytics screen shown inside [DashboardScreen] when the user selects
/// the Analytics item from the navigation drawer.
class AnalyticsScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const AnalyticsScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen> {
  _Period _period = _Period.sevenDays;
  FarmerStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final stats = await ref.read(userServiceProvider).getMyStats();
      if (mounted) {
        setState(() {
          _stats = stats;
        });
      }
    } catch (_) {}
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
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Title ────────────────────────────────────
                    Text(
                      'Analytics',
                      style: GoogleFonts.dmSans(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Deep-dive into model performance and usage across all\nAI modules.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // ── Period selector ──────────────────────────
                    _PeriodSelector(
                      selected: _period,
                      onChanged: (p) => setState(() => _period = p),
                    ),
                    const SizedBox(height: 22),

                    // ── Metric cards ─────────────────────────────
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final compact = constraints.maxWidth < 380;
                        final ultraCompact = constraints.maxWidth < 320;

                        return GridView.count(
                          crossAxisCount: ultraCompact ? 1 : 2,
                          crossAxisSpacing: compact ? 10 : 12,
                          mainAxisSpacing: compact ? 10 : 12,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio:
                              ultraCompact ? 1.65 : (compact ? 0.68 : 0.82),
                          children: [
                            _MetricCard(
                              iconData: FontAwesomeIcons.seedling,
                              iconBg: const Color(0xFF1B4F2A),
                              iconColor: _kPrimary,
                              value:
                                  _stats != null
                                      ? '${_stats!.agriculturePredictions}'
                                      : '—',
                              unit: ' predictions',
                              label: 'Agriculture AI',
                              trend: '+5.1% this week',
                              trendColor: _kPrimary,
                              chartColor: _kPrimary,
                              chartData: const [
                                0.55,
                                0.60,
                                0.58,
                                0.65,
                                0.70,
                                0.80,
                                0.88,
                              ],
                            ),
                            _MetricCard(
                              iconData: FontAwesomeIcons.fish,
                              iconBg: const Color(0xFF0D3040),
                              iconColor: _kAqua,
                              value:
                                  _stats != null
                                      ? '${_stats!.aquaculturePredictions}'
                                      : '—',
                              unit: ' predictions',
                              label: 'Aquaculture AI',
                              trend: '+12.3% this week',
                              trendColor: _kPrimary,
                              chartColor: _kAqua,
                              chartData: const [
                                0.40,
                                0.50,
                                0.55,
                                0.60,
                                0.65,
                                0.80,
                                0.95,
                              ],
                            ),
                            _MetricCard(
                              iconData: FontAwesomeIcons.cloud,
                              iconBg: const Color(0xFF3A1800),
                              iconColor: _kOrange,
                              value:
                                  _stats != null
                                      ? '${_stats!.weatherPredictions}'
                                      : '—',
                              unit: ' predictions',
                              label: 'Weather AI',
                              trend: '+2.4% this week',
                              trendColor: _kPrimary,
                              chartColor: _kOrange,
                              chartData: const [
                                0.70,
                                0.72,
                                0.75,
                                0.78,
                                0.80,
                                0.85,
                                0.92,
                              ],
                            ),
                            _MetricCard(
                              iconData: FontAwesomeIcons.bolt,
                              iconBg: const Color(0xFF3A2800),
                              iconColor: _kYellow,
                              value:
                                  _stats != null
                                      ? '${_stats!.energyPredictions}'
                                      : '—',
                              unit: ' predictions',
                              label: 'Energy AI',
                              trend: '+3.8% this week',
                              trendColor: _kPrimary,
                              chartColor: _kYellow,
                              chartData: const [
                                0.30,
                                0.40,
                                0.45,
                                0.50,
                                0.55,
                                0.65,
                                0.72,
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 22),

                    // ── Module Query Volume chart ─────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _kCardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _kBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Module Query Volume — Last 7 Days',
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Number of AI queries per module over time',
                            style: GoogleFonts.dmSans(
                              color: _kSubtle,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 14),
                          // Legend
                          Wrap(
                            spacing: 14,
                            runSpacing: 8,
                            children: const [
                              _LegendDot(
                                color: _kPrimary,
                                label: 'Agriculture',
                              ),
                              _LegendDot(color: _kAqua, label: 'Aquaculture'),
                              _LegendDot(color: _kOrange, label: 'Weather'),
                              _LegendDot(color: _kYellow, label: 'Energy'),
                            ],
                          ),
                          const SizedBox(height: 18),
                          _GroupedBarChart(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ── Module Performance Overview table ─────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _kCardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _kBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Module Performance Overview',
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Real-time health and accuracy metrics for each AI module',
                            style: GoogleFonts.dmSans(
                              color: _kSubtle,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 4),
                          _PerformanceTable(stats: _stats),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ── Activity Heatmap ──────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _kCardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _kBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_rounded,
                                color: _kSubtle,
                                size: 15,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Activity Heatmap — Last 28 Days',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const _ActivityHeatmap(),
                          const SizedBox(height: 12),
                          // Less → More legend
                          Row(
                            children: [
                              const Spacer(),
                              Text(
                                'Less',
                                style: GoogleFonts.dmSans(
                                  color: _kSubtle,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 6),
                              ...[0.1, 0.3, 0.55, 0.8, 1.0].map((v) {
                                return Container(
                                  width: 14,
                                  height: 14,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _kPrimary.withValues(alpha: v),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                );
                              }),
                              const SizedBox(width: 6),
                              Text(
                                'More',
                                style: GoogleFonts.dmSans(
                                  color: _kSubtle,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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

// ── Top bar ───────────────────────────────────────────────────────
// ── Period enum & selector ────────────────────────────────────────
enum _Period { sevenDays, thirtyDays, ninetyDays }

class _PeriodSelector extends StatelessWidget {
  final _Period selected;
  final ValueChanged<_Period> onChanged;
  const _PeriodSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _PeriodChip(
          label: '7d',
          period: _Period.sevenDays,
          selected: selected,
          onTap: onChanged,
        ),
        const SizedBox(width: 8),
        _PeriodChip(
          label: '30d',
          period: _Period.thirtyDays,
          selected: selected,
          onTap: onChanged,
        ),
        const SizedBox(width: 8),
        _PeriodChip(
          label: '90d',
          period: _Period.ninetyDays,
          selected: selected,
          onTap: onChanged,
        ),
      ],
    );
  }
}

class _PeriodChip extends StatelessWidget {
  final String label;
  final _Period period;
  final _Period selected;
  final ValueChanged<_Period> onTap;
  const _PeriodChip({
    required this.label,
    required this.period,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = period == selected;
    return GestureDetector(
      onTap: () => onTap(period),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? _kPrimary : _kCardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isActive ? _kPrimary : _kBorder, width: 1),
        ),
        child: Text(
          label,
          style: GoogleFonts.dmSans(
            color: isActive ? Colors.white : _kSubtle,
            fontSize: 13,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

// ── Metric card with sparkline ────────────────────────────────────
class _MetricCard extends StatelessWidget {
  final IconData iconData;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String unit;
  final String label;
  final String trend;
  final Color trendColor;
  final Color chartColor;
  final List<double> chartData;

  const _MetricCard({
    required this.iconData,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.unit,
    required this.label,
    required this.trend,
    required this.trendColor,
    required this.chartColor,
    required this.chartData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _kBorder, width: 1),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: FaIcon(iconData, color: iconColor, size: 15)),
          ),
          const SizedBox(height: 8),
          // Sparkline
          SizedBox(
            height: 40,
            child: _Sparkline(data: chartData, color: chartColor),
          ),
          const SizedBox(height: 8),
          // Value
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
                TextSpan(
                  text: unit,
                  style: GoogleFonts.dmSans(
                    color: _kSubtle,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          // Trend
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: trendColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.trending_up_rounded, color: trendColor, size: 12),
                  const SizedBox(width: 4),
                  Text(
                    trend,
                    style: GoogleFonts.dmSans(
                      color: trendColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Sparkline painter ─────────────────────────────────────────────
class _Sparkline extends StatelessWidget {
  final List<double> data;
  final Color color;
  const _Sparkline({required this.data, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SparklinePainter(data: data, color: color),
      child: const SizedBox.expand(),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> data;
  final Color color;
  const _SparklinePainter({required this.data, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;

    final path = Path();
    for (int i = 0; i < data.length; i++) {
      final x = i * size.width / (data.length - 1);
      final y = size.height - data[i] * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);

    // Draw fill
    final fillPath = Path()..addPath(path, Offset.zero);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.25), color.withValues(alpha: 0.0)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(_SparklinePainter old) => false;
}

// ── Legend dot ────────────────────────────────────────────────────
class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12)),
      ],
    );
  }
}

// ── Grouped bar chart ─────────────────────────────────────────────
class _GroupedBarChart extends StatelessWidget {
  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  // [agriculture, aquaculture, weather, energy] per day, normalised 0..1
  static const _raw = [
    [0.55, 0.40, 0.55, 0.45],
    [0.70, 0.60, 0.65, 0.50],
    [0.50, 0.55, 0.70, 0.60],
    [0.65, 0.45, 0.60, 0.55],
    [0.75, 0.70, 0.75, 0.65],
    [0.80, 0.85, 0.80, 0.70],
    [0.95, 0.90, 0.85, 0.80],
  ];

  static const _colors = [
    _kPrimary,
    _kAqua,
    _kOrange,
    Color.fromARGB(255, 198, 174, 103),
  ];

  @override
  Widget build(BuildContext context) {
    const barMaxH = 110.0;
    const barW = 6.0;
    const groupGap = 4.0;

    return SizedBox(
      height: barMaxH + 24,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(_days.length, (di) {
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (ci) {
                    return Container(
                      width: barW,
                      height: barMaxH * _raw[di][ci],
                      margin: EdgeInsets.only(right: ci < 3 ? groupGap : 0),
                      decoration: BoxDecoration(
                        color: _colors[ci],
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 6),
                Text(
                  _days[di],
                  style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 10),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// ── Module performance table ──────────────────────────────────────
class _PerformanceTable extends StatelessWidget {
  final FarmerStats? stats;
  const _PerformanceTable({this.stats});

  @override
  Widget build(BuildContext context) {
    final rows = [
      _PerfRow(
        icon: FontAwesomeIcons.seedling,
        iconColor: _kPrimary,
        iconBg: const Color(0xFF1B4F2A),
        name: 'Agriculture',
        models: 28,
        queries: stats != null ? '${stats!.agriculturePredictions}' : '—',
        accuracy: 94,
        accuracyColor: _kPrimary,
      ),
      _PerfRow(
        icon: FontAwesomeIcons.fish,
        iconColor: _kAqua,
        iconBg: const Color(0xFF0D3040),
        name: 'Aquaculture',
        models: 30,
        queries: stats != null ? '${stats!.aquaculturePredictions}' : '—',
        accuracy: 88,
        accuracyColor: _kAqua,
      ),
      _PerfRow(
        icon: FontAwesomeIcons.cloud,
        iconColor: _kOrange,
        iconBg: const Color(0xFF3A1800),
        name: 'Weather',
        models: 22,
        queries: stats != null ? '${stats!.weatherPredictions}' : '—',
        accuracy: 98,
        accuracyColor: _kOrange,
      ),
      _PerfRow(
        icon: FontAwesomeIcons.bolt,
        iconColor: _kYellow,
        iconBg: const Color(0xFF3A2800),
        name: 'Energy',
        models: 18,
        queries: stats != null ? '${stats!.energyPredictions}' : '—',
        accuracy: 92,
        accuracyColor: _kYellow,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final minTableWidth =
            constraints.maxWidth < 420 ? 560.0 : constraints.maxWidth;
        const modelsColWidth = 72.0;
        const queriesColWidth = 88.0;
        const accuracyColWidth = 110.0;
        final moduleColWidth = (minTableWidth -
                modelsColWidth -
                queriesColWidth -
                accuracyColWidth)
            .clamp(220.0, 420.0);
        final tableWidth =
            moduleColWidth +
            modelsColWidth +
            queriesColWidth +
            accuracyColWidth;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: tableWidth),
            child: Column(
              children: [
                // Header row
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      SizedBox(
                        width: moduleColWidth,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'MODULE',
                              style: GoogleFonts.dmSans(
                                color: _kSubtle,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: modelsColWidth,
                        child: Align(
                          alignment: Alignment.center,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'MODELS',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSans(
                                color: _kSubtle,
                                fontSize: 8,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: queriesColWidth,
                        child: Align(
                          alignment: Alignment.center,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'QUERIES',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSans(
                                color: _kSubtle,
                                fontSize: 8,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: accuracyColWidth,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'ACCUR.',
                              textAlign: TextAlign.end,
                              style: GoogleFonts.dmSans(
                                color: _kSubtle,
                                fontSize: 8,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Divider
                Divider(color: _kBorder, thickness: 0.5, height: 0),
                // Data rows
                ...List.generate(rows.length, (i) {
                  final r = rows[i];
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          children: [
                            // Module name + icon
                            SizedBox(
                              width: moduleColWidth,
                              child: Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: r.iconBg,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: FaIcon(
                                        r.icon,
                                        color: r.iconColor,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      r.name,
                                      style: GoogleFonts.dmSans(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Models
                            SizedBox(
                              width: modelsColWidth,
                              child: Text(
                                '${r.models}',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            // Queries
                            SizedBox(
                              width: queriesColWidth,
                              child: Text(
                                r.queries,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            // Accuracy bar + value
                            SizedBox(
                              width: accuracyColWidth,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: r.accuracyColor,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${r.accuracy}',
                                    style: GoogleFonts.dmSans(
                                      color: r.accuracyColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (i < rows.length - 1)
                        Divider(color: _kBorder, thickness: 0.5, height: 0),
                    ],
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PerfRow {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String name;
  final int models;
  final String queries;
  final int accuracy;
  final Color accuracyColor;

  const _PerfRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.name,
    required this.models,
    required this.queries,
    required this.accuracy,
    required this.accuracyColor,
  });
}

// ── Activity heatmap ──────────────────────────────────────────────
class _ActivityHeatmap extends StatelessWidget {
  const _ActivityHeatmap();

  // 56 cells (4 rows × 14 cols), values 0..1 representing activity intensity
  static const _data = [
    [0.9, 0.7, 1.0, 0.8, 0.6, 0.9, 0.7, 0.8, 1.0, 0.6, 0.9, 0.7, 0.8, 1.0],
    [0.8, 1.0, 0.9, 0.7, 1.0, 0.8, 0.6, 0.9, 0.7, 1.0, 0.8, 0.6, 0.9, 0.7],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(_data.length, (row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            children: List.generate(_data[row].length, (col) {
              final v = _data[row][col];
              return Expanded(
                child: Container(
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: _kPrimary.withValues(alpha: v * 0.85 + 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }
}

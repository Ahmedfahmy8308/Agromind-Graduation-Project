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


const _kBg = Color(0xFF0A1F10);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);

class OverviewScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const OverviewScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends ConsumerState<OverviewScreen> {
  bool _showAllFeed = false;
  bool _isLoading = true;
  String _firstName = '';
  FarmerStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final userService = ref.read(userServiceProvider);
      final currentUser = ref.read(currentUserProvider).valueOrNull;

      RegularUserProfile? profile;
      try {
        profile = await userService.getFarmerProfile();
      } catch (_) {
        // Fallback for admins/users without farmer profile
      }

      final stats = await userService.getMyStats();

      if (mounted) {
        setState(() {
          _firstName = profile?.firstName ?? currentUser?.firstName ?? '';
          _stats = stats;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  static const List<_FeedEntry> _feedEntries = [
    _FeedEntry(
      icon: FontAwesomeIcons.seedling,
      iconColor: _kPrimary,
      title: 'Crop yield forecast updated — North field +8.4%',
      time: '2 min ago',
      badge: _Badge.success,
    ),
    _FeedEntry(
      icon: FontAwesomeIcons.fish,
      iconColor: Color(0xFF29B6F6),
      title: 'Pond B dissolved oxygen at 3.2 mg/L — critical',
      time: '14 min ago',
      badge: _Badge.alert,
    ),
    _FeedEntry(
      icon: FontAwesomeIcons.temperatureHigh,
      iconColor: Color(0xFFFF8A65),
      title: 'Heat stress risk: temperatures exceeding 36°C Thu-Sat',
      time: '1 hr ago',
      badge: _Badge.alert,
    ),
    _FeedEntry(
      icon: FontAwesomeIcons.sun,
      iconColor: Color(0xFFFFCA28),
      title: 'Solar pumps operating at 94% efficiency today',
      time: '3 hr ago',
      badge: _Badge.success,
    ),
    _FeedEntry(
      icon: FontAwesomeIcons.circleCheck,
      iconColor: Color(0xFF26C6DA),
      title: 'Weekly irrigation schedule optimized — saves 12%',
      time: '5 hr ago',
      badge: _Badge.info,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final visibleFeedEntries =
        _showAllFeed ? _feedEntries : _feedEntries.take(3).toList();

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            DashboardTopBar(onMenuTap: widget.onMenuTap),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: _kPrimary))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 20, 16, 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                _firstName.isNotEmpty ? 'Good morning, $_firstName!' : 'Good morning!',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                    const SizedBox(height: 6),
                    Text(
                      "Here's what's happening across your farm\noperations today.",
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _StatusBadge(),
                    const SizedBox(height: 22),
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 0.88,
                      children: [
                        _StatCard(
                          iconData: FontAwesomeIcons.chartPie,
                          iconBg: const Color(0xFF1B4F2A),
                          iconColor: _kPrimary,
                          value: _stats != null ? '${_stats!.totalPredictions}' : '—',
                          label: 'Total Predictions',
                          sub: 'Across all active AI models',
                        ),
                        _StatCard(
                          iconData: FontAwesomeIcons.comments,
                          iconBg: const Color(0xFF4A2010),
                          iconColor: const Color(0xFFFF8A65),
                          value: _stats != null ? '${_stats!.conversations}' : '—',
                          label: 'AI Conversations',
                          sub: 'Active chat assistant sessions',
                        ),
                        _StatCard(
                          iconData: FontAwesomeIcons.seedling,
                          iconBg: const Color(0xFF0D3A38),
                          iconColor: const Color(0xFF26C6DA),
                          value: _stats != null ? '${_stats!.agriculturePredictions}' : '—',
                          label: 'Agriculture Predictions',
                          sub: 'Crop yield & soil insights',
                        ),
                        _StatCard(
                          iconData: FontAwesomeIcons.fish,
                          iconBg: const Color(0xFF0D3040),
                          iconColor: const Color(0xFF29B6F6),
                          value: _stats != null ? '${_stats!.aquaculturePredictions}' : '—',
                          label: 'Aquaculture Predictions',
                          sub: 'Water quality & health indices',
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    _SectionHeader(
                      title: 'AI Activity Feed',
                      actionLabel: _showAllFeed ? 'View less' : 'View all',
                      onActionTap: () {
                        setState(() => _showAllFeed = !_showAllFeed);
                      },
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Latest insights from your AI models',
                      style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2D6B3E),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF4CAF50,
                            ).withValues(alpha: 0.12),
                            blurRadius: 22,
                            spreadRadius: -2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          for (int i = 0; i < visibleFeedEntries.length; i++)
                            _FeedItem(
                              icon: visibleFeedEntries[i].icon,
                              iconColor: visibleFeedEntries[i].iconColor,
                              title: visibleFeedEntries[i].title,
                              time: visibleFeedEntries[i].time,
                              badge: visibleFeedEntries[i].badge,
                              isLast: i == visibleFeedEntries.length - 1,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2D6B3E),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF4CAF50,
                            ).withValues(alpha: 0.12),
                            blurRadius: 22,
                            spreadRadius: -2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Queries This Week',
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _stats != null ? '${_stats!.totalPredictions}' : '—',
                            style: GoogleFonts.dmSans(
                              color: _kPrimary,
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const _BarChart(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2D6B3E),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF4CAF50,
                            ).withValues(alpha: 0.12),
                            blurRadius: 22,
                            spreadRadius: -2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Model Health',
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const _HealthBar(
                            label: 'Agriculture',
                            percent: 0.96,
                            value: '96%',
                            color: _kPrimary,
                          ),
                          const SizedBox(height: 14),
                          const _HealthBar(
                            label: 'Aquaculture',
                            percent: 0.88,
                            value: '88%',
                            color: Color(0xFF29B6F6),
                          ),
                          const SizedBox(height: 14),
                          const _HealthBar(
                            label: 'Weather',
                            percent: 0.99,
                            value: '99%',
                            color: Color(0xFFFF8A65),
                          ),
                          const SizedBox(height: 14),
                          const _HealthBar(
                            label: 'Energy',
                            percent: 0.94,
                            value: '94%',
                            color: Color(0xFFFFCA28),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF4CAF50),
                            blurRadius: 18,
                            offset: Offset(0, 6),
                            spreadRadius: -4,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Pro Tip',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Activate the Aquaculture AI chat now to get real-time recommendations for Pond B's critical DO levels.",
                            style: GoogleFonts.dmSans(
                              color: Colors.white,
                              fontSize: 13,
                              height: 1.5,
                            ),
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

class _StatusBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: _kPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _kPrimary.withValues(alpha: 0.4), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: _kPrimary,
            ),
          ),
          const SizedBox(width: 7),
          Text(
            'All systems operational',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData iconData;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;
  final String sub;

  const _StatCard({
    required this.iconData,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2D6B3E), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4CAF50).withValues(alpha: 0.12),
            blurRadius: 22,
            spreadRadius: -2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: FaIcon(iconData, color: iconColor, size: 16)),
          ),
          const Spacer(),
          Text(
            value,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            sub,
            style: GoogleFonts.dmSans(
              color: _kSubtle,
              fontSize: 11,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.dmSans(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionLabel!,
              style: GoogleFonts.dmSans(
                color: _kPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}

class _FeedEntry {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String time;
  final _Badge badge;

  const _FeedEntry({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.time,
    required this.badge,
  });
}

enum _Badge { success, alert, info }

class _FeedItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String time;
  final _Badge badge;
  final bool isLast;

  const _FeedItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.time,
    required this.badge,
    required this.isLast,
  });

  Color get _badgeBg {
    switch (badge) {
      case _Badge.success:
        return const Color(0xFF1A4D24);
      case _Badge.alert:
        return const Color(0xFFBF360C);
      case _Badge.info:
        return const Color(0xFF0D3A4D);
    }
  }

  Color get _badgeFg {
    switch (badge) {
      case _Badge.success:
        return _kPrimary;
      case _Badge.alert:
        return Colors.white;
      case _Badge.info:
        return const Color(0xFF26C6DA);
    }
  }

  String get _badgeText {
    switch (badge) {
      case _Badge.success:
        return 'Success';
      case _Badge.alert:
        return 'Alert';
      case _Badge.info:
        return 'Info';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          isLast
              ? null
              : const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFF1E4C28), width: 0.5),
                ),
              ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: FaIcon(icon, color: iconColor, size: 14)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: _badgeBg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _badgeFg.withValues(alpha: 0.35),
                width: 1,
              ),
            ),
            child: Text(
              _badgeText,
              style: GoogleFonts.dmSans(
                color: _badgeFg,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChart extends StatelessWidget {
  static const _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  static const _values = [0.35, 0.55, 0.40, 0.50, 0.45, 0.70, 1.0];

  const _BarChart();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(_days.length, (i) {
          final isToday = i == _days.length - 1;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 56 * _values[i],
                    decoration: BoxDecoration(
                      color:
                          isToday
                              ? _kPrimary
                              : _kPrimary.withValues(alpha: 0.30),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _days[i],
                    style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _HealthBar extends StatelessWidget {
  final String label;
  final double percent;
  final String value;
  final Color color;

  const _HealthBar({
    required this.label,
    required this.percent,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
            ),
            Text(
              value,
              style: GoogleFonts.dmSans(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 6,
            backgroundColor: color.withValues(alpha: 0.15),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

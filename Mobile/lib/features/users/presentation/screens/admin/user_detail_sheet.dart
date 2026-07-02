/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../../dependency_injection.dart' show adminServiceProvider;
import '../../../data/models/admin_models.dart';

class UserDetailSheet extends ConsumerStatefulWidget {
  final String userId;
  final VoidCallback onStatusToggled;

  const UserDetailSheet({
    super.key,
    required this.userId,
    required this.onStatusToggled,
  });

  @override
  ConsumerState<UserDetailSheet> createState() => _UserDetailSheetState();
}

class _UserDetailSheetState extends ConsumerState<UserDetailSheet> {
  bool _isLoading = true;
  String? _error;
  UserStatsResponse? _stats;
  bool _toggling = false;

  @override
  void initState() {
    super.initState();
    _loadUserStats();
  }

  Future<void> _loadUserStats() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final data = await ref.read(adminServiceProvider).getUserStats(widget.userId);
      if (mounted) {
        setState(() {
          _stats = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _toggleUserStatus() async {
    if (_toggling || _stats == null) return;
    setState(() => _toggling = true);
    try {
      final active = await ref.read(adminServiceProvider).toggleUserActive(widget.userId);
      widget.onStatusToggled();
      if (mounted) {
        setState(() {
          _stats = UserStatsResponse(
            user: AdminUserSummary(
              id: _stats!.user.id,
              userName: _stats!.user.userName,
              firstName: _stats!.user.firstName,
              lastName: _stats!.user.lastName,
              fullName: _stats!.user.fullName,
              email: _stats!.user.email,
              phoneNumber: _stats!.user.phoneNumber,
              role: _stats!.user.role,
              isActive: active,
              createdDate: _stats!.user.createdDate,
            ),
            agricultureTotal: _stats!.agricultureTotal,
            cropDiseaseCount: _stats!.cropDiseaseCount,
            cropRecommendationCount: _stats!.cropRecommendationCount,
            cropYieldCount: _stats!.cropYieldCount,
            fertilizerCount: _stats!.fertilizerCount,
            fruitRipenessCount: _stats!.fruitRipenessCount,
            fruitTypeCount: _stats!.fruitTypeCount,
            irrigationCount: _stats!.irrigationCount,
            aquacultureTotal: _stats!.aquacultureTotal,
            fishDiseaseCount: _stats!.fishDiseaseCount,
            fishGrowthCount: _stats!.fishGrowthCount,
            fishTypeCount: _stats!.fishTypeCount,
            shrimpDiseaseCount: _stats!.shrimpDiseaseCount,
            waterQualityCount: _stats!.waterQualityCount,
            fishStockCount: _stats!.fishStockCount,
            shrimpStockCount: _stats!.shrimpStockCount,
            weatherTotal: _stats!.weatherTotal,
            droughtCount: _stats!.droughtCount,
            floodCount: _stats!.floodCount,
            rainfallCount: _stats!.rainfallCount,
            shortTermCount: _stats!.shortTermCount,
            energyTotal: _stats!.energyTotal,
            energyConsumptionCount: _stats!.energyConsumptionCount,
            solarForecastCount: _stats!.solarForecastCount,
            predictionsTotal: _stats!.predictionsTotal,
            conversations: _stats!.conversations,
          );
          _toggling = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _toggling = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}', style: GoogleFonts.dmSans(color: Colors.white)),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF4CAF50);
    const darkGreenBg = Color(0xFF06140B);
    const accentBorder = Color(0xFF1B3D24);
    const textSub = Color(0xFF7A9A7A);

    return Container(
      height: MediaQuery.of(context).size.height * 0.82,
      decoration: const BoxDecoration(
        color: darkGreenBg,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          // Drag handle
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: primaryGreen.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),

          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: primaryGreen))
                : _error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline_rounded, color: Colors.red, size: 48),
                            const SizedBox(height: 12),
                            Text(
                              'Failed to load user details',
                              style: GoogleFonts.dmSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _error!,
                              style: GoogleFonts.dmSans(color: Colors.white38, fontSize: 13),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                    : _buildStatsContent(primaryGreen, accentBorder, textSub),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsContent(Color primary, Color border, Color sub) {
    final user = _stats!.user;
    final initials = '${user.firstName.isNotEmpty ? user.firstName[0] : ''}${user.lastName.isNotEmpty ? user.lastName[0] : ''}'.toUpperCase();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Profile Header Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D2B1A), Color(0xFF081C11)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: primary.withValues(alpha: 0.12),
                  child: Text(
                    initials.isEmpty ? 'U' : initials,
                    style: GoogleFonts.dmSans(color: primary, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.fullName,
                        style: GoogleFonts.dmSans(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        user.email,
                        style: GoogleFonts.dmSans(color: sub, fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: user.role == 'Admin' ? Colors.blue.withValues(alpha: 0.15) : primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          user.role,
                          style: GoogleFonts.dmSans(
                            color: user.role == 'Admin' ? Colors.blue : primary,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Action Status Card
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0A2013),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Account Status',
                      style: GoogleFonts.dmSans(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user.isActive ? 'Active & operational' : 'Blocked / Suspended',
                      style: GoogleFonts.dmSans(color: user.isActive ? primary : Colors.red, fontSize: 12),
                    ),
                  ],
                ),
                _toggling
                    ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: primary))
                    : Switch(
                        value: user.isActive,
                        onChanged: (_) => _toggleUserStatus(),
                        activeThumbColor: primary,
                        activeTrackColor: primary.withValues(alpha: 0.35),
                        inactiveThumbColor: Colors.grey,
                        inactiveTrackColor: Colors.black26,
                      ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Overview Statistics Label
          Text(
            'USER AI BREAKDOWN',
            style: GoogleFonts.dmSans(color: sub, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2),
          ),
          const SizedBox(height: 12),

          // Model categories cards
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.45,
            children: [
              _StatsGridItem(
                icon: FontAwesomeIcons.seedling,
                color: primary,
                title: 'Agriculture',
                total: _stats!.agricultureTotal,
                breakdowns: {
                  'Yield Forecast': _stats!.cropYieldCount,
                  'Recommendation': _stats!.cropRecommendationCount,
                  'Diseases': _stats!.cropDiseaseCount,
                  'Fertilizer': _stats!.fertilizerCount,
                  'Fruit Ripeness': _stats!.fruitRipenessCount,
                  'Fruit Type': _stats!.fruitTypeCount,
                  'Irrigation': _stats!.irrigationCount,
                },
              ),
              _StatsGridItem(
                icon: FontAwesomeIcons.fish,
                color: const Color(0xFF29B6F6),
                title: 'Aquaculture',
                total: _stats!.aquacultureTotal,
                breakdowns: {
                  'Diseases': _stats!.fishDiseaseCount,
                  'Growth Model': _stats!.fishGrowthCount,
                  'Fish Type': _stats!.fishTypeCount,
                  'Shrimp Disease': _stats!.shrimpDiseaseCount,
                  'Water Quality': _stats!.waterQualityCount,
                  'Fish Stock': _stats!.fishStockCount,
                  'Shrimp Stock': _stats!.shrimpStockCount,
                },
              ),
              _StatsGridItem(
                icon: FontAwesomeIcons.cloudSun,
                color: const Color(0xFFFF8A65),
                title: 'Weather AI',
                total: _stats!.weatherTotal,
                breakdowns: {
                  'Drought Index': _stats!.droughtCount,
                  'Flood Probability': _stats!.floodCount,
                  'Rainfall Intensity': _stats!.rainfallCount,
                  'Short-term Forecast': _stats!.shortTermCount,
                },
              ),
              _StatsGridItem(
                icon: FontAwesomeIcons.bolt,
                color: const Color(0xFFFFCA28),
                title: 'Energy AI',
                total: _stats!.energyTotal,
                breakdowns: {
                  'Consumption': _stats!.energyConsumptionCount,
                  'Solar Forecast': _stats!.solarForecastCount,
                },
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Bottom general info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0D2B1A).withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _GeneralTile(label: 'Total Runs', value: '${_stats!.predictionsTotal}', primary: primary),
                _GeneralTile(label: 'Chat Sessions', value: '${_stats!.conversations}', primary: primary),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _StatsGridItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final int total;
  final Map<String, int> breakdowns;

  const _StatsGridItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.total,
    required this.breakdowns,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: const Color(0xFF08180E),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Row(
                children: [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 10),
                  Text(title, style: GoogleFonts.dmSans(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView(
                  shrinkWrap: true,
                  children: breakdowns.entries.map((e) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(e.key, style: GoogleFonts.dmSans(color: Colors.white70, fontSize: 14)),
                          Text('${e.value}', style: GoogleFonts.jetBrainsMono(color: color, fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Close', style: GoogleFonts.dmSans(color: color)),
                )
              ],
            );
          },
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0A2012),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF1B3D24)),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.dmSans(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$total',
              style: GoogleFonts.jetBrainsMono(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            Text(
              'Click to see breakdown',
              style: GoogleFonts.dmSans(color: Colors.white30, fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }
}

class _GeneralTile extends StatelessWidget {
  final String label;
  final String value;
  final Color primary;

  const _GeneralTile({
    required this.label,
    required this.value,
    required this.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.jetBrainsMono(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.dmSans(color: const Color(0xFF7A9A7A), fontSize: 12),
        ),
      ],
    );
  }
}

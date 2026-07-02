/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../../dependency_injection.dart' show adminServiceProvider;
import '../../../data/models/admin_models.dart';
import 'user_detail_sheet.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const AdminDashboardScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Stats State
  bool _loadingStats = true;
  String? _statsError;
  AdminDashboardStats? _stats;

  // Users Directory State
  bool _loadingUsers = true;
  String? _usersError;
  List<AdminUserSummary> _users = [];
  int _page = 1;
  int _totalPages = 1;
  int _totalUsersCount = 0;
  final int _pageSize = 8;
  String _searchTerm = '';
  Timer? _debounceTimer;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadStats();
    _loadUsers();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadStats() async {
    if (!mounted) return;
    setState(() {
      _loadingStats = true;
      _statsError = null;
    });
    try {
      final data = await ref.read(adminServiceProvider).getAdminDashboardStats();
      if (mounted) {
        setState(() {
          _stats = data;
          _loadingStats = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _statsError = e.toString();
          _loadingStats = false;
        });
      }
    }
  }

  Future<void> _loadUsers() async {
    if (!mounted) return;
    setState(() {
      _loadingUsers = true;
      _usersError = null;
    });
    try {
      final pagedData = await ref.read(adminServiceProvider).getUsersList(
            pageNumber: _page,
            pageSize: _pageSize,
            searchTerm: _searchTerm.trim().isNotEmpty ? _searchTerm : null,
          );
      if (mounted) {
        setState(() {
          _users = pagedData.items;
          _totalPages = pagedData.totalPages;
          _totalUsersCount = pagedData.totalCount;
          _loadingUsers = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _usersError = e.toString();
          _loadingUsers = false;
        });
      }
    }
  }

  void _onSearchChanged(String text) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _searchTerm = text;
          _page = 1;
        });
        _loadUsers();
      }
    });
  }

  Future<void> _toggleUserStatus(String userId, bool currentStatus) async {
    try {
      final updatedStatus = await ref.read(adminServiceProvider).toggleUserActive(userId);
      if (mounted) {
        setState(() {
          final index = _users.indexWhere((u) => u.id == userId);
          if (index != -1) {
            _users[index] = AdminUserSummary(
              id: _users[index].id,
              userName: _users[index].userName,
              firstName: _users[index].firstName,
              lastName: _users[index].lastName,
              fullName: _users[index].fullName,
              email: _users[index].email,
              phoneNumber: _users[index].phoneNumber,
              role: _users[index].role,
              isActive: updatedStatus,
              createdDate: _users[index].createdDate,
            );
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'User account has been ${updatedStatus ? "activated" : "deactivated"}',
              style: GoogleFonts.dmSans(color: Colors.white),
            ),
            backgroundColor: updatedStatus ? const Color(0xFF4CAF50) : Colors.orange,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed: ${e.toString()}', style: GoogleFonts.dmSans(color: Colors.white)),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showUserDetails(String userId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return UserDetailSheet(
          userId: userId,
          onStatusToggled: () {
            _loadUsers();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF4CAF50);
    const darkGreenBg = Color(0xFF0A1F10);
    const cardBorderColor = Color(0xFF2D6B3E);
    const subtleText = Color(0xFF7A9A7A);

    return Scaffold(
      backgroundColor: darkGreenBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: widget.onMenuTap,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D2B1A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFF1E4C28), width: 1),
                      ),
                      child: const Icon(Icons.menu_rounded, color: Colors.white, size: 18),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Admin Dashboard',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      _loadStats();
                      _loadUsers();
                    },
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D2B1A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFF1E4C28), width: 1),
                      ),
                      child: const Icon(Icons.refresh_rounded, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ),

            // Tab Bar
            TabBar(
              controller: _tabController,
              labelColor: primaryGreen,
              unselectedLabelColor: subtleText,
              indicatorColor: primaryGreen,
              dividerColor: Colors.white10,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: const [
                Tab(icon: Icon(Icons.dashboard_rounded, size: 20), text: 'System Stats'),
                Tab(icon: Icon(Icons.people_alt_rounded, size: 20), text: 'User Directory'),
              ],
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Overview Tab
                  _buildOverviewTab(primaryGreen, cardBorderColor, subtleText),
                  // Users Tab
                  _buildUsersTab(primaryGreen, cardBorderColor, subtleText),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab(Color primary, Color border, Color sub) {
    if (_loadingStats) {
      return Center(child: CircularProgressIndicator(color: primary));
    }
    if (_statsError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
              const SizedBox(height: 12),
              Text(
                'Could not load system analytics',
                style: GoogleFonts.dmSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                _statsError!,
                style: GoogleFonts.dmSans(color: Colors.white30, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    final s = _stats!;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Label
          Text(
            'SYSTEM ANALYTICS',
            style: GoogleFonts.dmSans(color: sub, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2),
          ),
          const SizedBox(height: 12),

          // Overview Stats Grid
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.12,
            children: [
              _StatGridCard(
                icon: FontAwesomeIcons.users,
                color: Colors.white,
                iconBg: const Color(0xFF1E3524),
                title: 'Total Users',
                value: '${s.totalUsers}',
                sub: '${s.totalRegularUsers} Farmers · ${s.totalAdmins} Admins',
                border: border,
              ),
              _StatGridCard(
                icon: FontAwesomeIcons.chartLine,
                color: primary,
                iconBg: const Color(0xFF0F361B),
                title: 'AI Run Count',
                value: '${s.predictionsTotal}',
                sub: 'Global prediction count',
                border: border,
              ),
              _StatGridCard(
                icon: FontAwesomeIcons.image,
                color: const Color(0xFF26C6DA),
                iconBg: const Color(0xFF082D36),
                title: 'Uploaded Images',
                value: '${s.totalImages}',
                sub: 'For crop/fish detection',
                border: border,
              ),
              _StatGridCard(
                icon: FontAwesomeIcons.comments,
                color: const Color(0xFFFF8A65),
                iconBg: const Color(0xFF38231C),
                title: 'Assistant Chats',
                value: '${s.totalConversations}',
                sub: '${s.totalMessages} chatbot messages',
                border: border,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Categorized AI Breakdowns Label
          Text(
            'MODEL CATEGORY BREAKDOWNS',
            style: GoogleFonts.dmSans(color: sub, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2),
          ),
          const SizedBox(height: 12),

          // Module Prediction Breakdowns
          _CategoryStatsCard(
            title: 'Agriculture Module',
            icon: FontAwesomeIcons.seedling,
            color: primary,
            total: s.agricultureTotal,
            border: border,
            sub: sub,
            breakdowns: {
              'Crop Yield Forecast': s.cropYieldCount,
              'Crop Recommendation': s.cropRecommendationCount,
              'Crop Disease Detection': s.cropDiseaseCount,
              'Fertilizer Optimization': s.fertilizerCount,
              'Fruits Ripeness': s.fruitRipenessCount,
              'Fruits Type': s.fruitTypeCount,
              'Irrigation Management': s.irrigationCount,
            },
          ),
          const SizedBox(height: 12),

          _CategoryStatsCard(
            title: 'Aquaculture Module',
            icon: FontAwesomeIcons.fish,
            color: const Color(0xFF29B6F6),
            total: s.aquacultureTotal,
            border: border,
            sub: sub,
            breakdowns: {
              'Fish Disease Detection': s.fishDiseaseCount,
              'Fish Growth Forecast': s.fishGrowthCount,
              'Fish Type Identification': s.fishTypeCount,
              'Shrimp Disease Detection': s.shrimpDiseaseCount,
              'Water Quality Forecast': s.waterQualityCount,
              'Fish Stock Elimination': s.fishStockCount,
              'Shrimp Stock Elimination': s.shrimpStockCount,
            },
          ),
          const SizedBox(height: 12),

          _CategoryStatsCard(
            title: 'Weather Module',
            icon: FontAwesomeIcons.cloudSun,
            color: const Color(0xFFFF8A65),
            total: s.weatherTotal,
            border: border,
            sub: sub,
            breakdowns: {
              'Drought Risk Index': s.droughtCount,
              'Flood Probability': s.floodCount,
              'Rainfall Intensity': s.rainfallCount,
              'Short-term Forecast': s.shortTermCount,
            },
          ),
          const SizedBox(height: 12),

          _CategoryStatsCard(
            title: 'Energy Module',
            icon: FontAwesomeIcons.bolt,
            color: const Color(0xFFFFCA28),
            total: s.energyTotal,
            border: border,
            sub: sub,
            breakdowns: {
              'Energy Consumption': s.energyConsumptionCount,
              'Solar Power Forecast': s.solarForecastCount,
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUsersTab(Color primary, Color border, Color sub) {
    return Column(
      children: [
        // Search Input
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF0D2B1A),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: border.withValues(alpha: 0.5)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: sub, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: _onSearchChanged,
                    style: GoogleFonts.dmSans(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Search users by name, email...',
                      hintStyle: GoogleFonts.dmSans(color: Colors.white30, fontSize: 14),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (_searchController.text.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      _searchController.clear();
                      _onSearchChanged('');
                    },
                    child: Icon(Icons.close_rounded, color: sub, size: 18),
                  ),
              ],
            ),
          ),
        ),

        // List
        Expanded(
          child: _loadingUsers
              ? Center(child: CircularProgressIndicator(color: primary))
              : _usersError != null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
                          const SizedBox(height: 8),
                          Text('Failed to load user directory', style: GoogleFonts.dmSans(color: Colors.white)),
                        ],
                      ),
                    )
                  : _users.isEmpty
                      ? Center(
                          child: Text(
                            'No users found matches your query',
                            style: GoogleFonts.dmSans(color: sub, fontSize: 14),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                          itemCount: _users.length,
                          itemBuilder: (context, idx) {
                            final user = _users[idx];
                            return _UserListCard(
                              user: user,
                              border: border,
                              primary: primary,
                              sub: sub,
                              onTap: () => _showUserDetails(user.id),
                              onStatusToggle: (status) => _toggleUserStatus(user.id, status),
                            );
                          },
                        ),
        ),

        // Pagination Bar
        if (!_loadingUsers && _usersError == null && _totalPages > 1)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
              color: Color(0xFF07180D),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: $_totalUsersCount users',
                  style: GoogleFonts.dmSans(color: sub, fontSize: 13),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left_rounded),
                      onPressed: _page > 1
                          ? () {
                              setState(() => _page--);
                              _loadUsers();
                            }
                          : null,
                      color: Colors.white,
                      disabledColor: Colors.white24,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Page $_page of $_totalPages',
                      style: GoogleFonts.dmSans(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      icon: const Icon(Icons.chevron_right_rounded),
                      onPressed: _page < _totalPages
                          ? () {
                              setState(() => _page++);
                              _loadUsers();
                            }
                          : null,
                      color: Colors.white,
                      disabledColor: Colors.white24,
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// ── Widget Helper Components ─────────────────────────────────────

class _StatGridCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color iconBg;
  final String title;
  final String value;
  final String sub;
  final Color border;

  const _StatGridCard({
    required this.icon,
    required this.color,
    required this.iconBg,
    required this.title,
    required this.value,
    required this.sub,
    required this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D2B1A).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
            child: Center(child: FaIcon(icon, color: color, size: 14)),
          ),
          const Spacer(),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: GoogleFonts.dmSans(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            sub,
            style: GoogleFonts.dmSans(color: const Color(0xFF7A9A7A), fontSize: 10, height: 1.2),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _CategoryStatsCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final int total;
  final Color border;
  final Color sub;
  final Map<String, int> breakdowns;

  const _CategoryStatsCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.total,
    required this.border,
    required this.sub,
    required this.breakdowns,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D2B1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      padding: const EdgeInsets.all(16),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        iconColor: color,
        collapsedIconColor: sub,
        title: Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.dmSans(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  '$total global prediction runs',
                  style: GoogleFonts.dmSans(color: sub, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
        children: breakdowns.entries.map((e) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  e.key,
                  style: GoogleFonts.dmSans(color: Colors.white70, fontSize: 13),
                ),
                Text(
                  '${e.value}',
                  style: GoogleFonts.jetBrainsMono(color: color, fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _UserListCard extends StatelessWidget {
  final AdminUserSummary user;
  final Color border;
  final Color primary;
  final Color sub;
  final VoidCallback onTap;
  final ValueChanged<bool> onStatusToggle;

  const _UserListCard({
    required this.user,
    required this.border,
    required this.primary,
    required this.sub,
    required this.onTap,
    required this.onStatusToggle,
  });

  @override
  Widget build(BuildContext context) {
    final initials = '${user.firstName.isNotEmpty ? user.firstName[0] : ''}${user.lastName.isNotEmpty ? user.lastName[0] : ''}'.toUpperCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2B1A).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: primary.withValues(alpha: 0.12),
          child: Text(
            initials.isEmpty ? 'U' : initials,
            style: GoogleFonts.dmSans(color: primary, fontWeight: FontWeight.bold),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                user.fullName,
                style: GoogleFonts.dmSans(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: user.role == 'Admin' ? Colors.blue.withValues(alpha: 0.15) : primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                user.role,
                style: GoogleFonts.dmSans(
                  color: user.role == 'Admin' ? Colors.blue : primary,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(user.email, style: GoogleFonts.dmSans(color: sub, fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              user.isActive ? 'Active' : 'Deactivated / Suspended',
              style: GoogleFonts.dmSans(color: user.isActive ? primary : Colors.red, fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: sub.withValues(alpha: 0.6),
          size: 14,
        ),
      ),
    );
  }
}

/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../dependency_injection.dart';
import '../../../../core/utils/helpers.dart';
import '../../../shared/widgets/dashboard_drawer.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../data/models/user_models.dart';

// ────────────────────────────────────────────────────────────────
// Design constants
// ────────────────────────────────────────────────────────────────
const _kBg = Color(0xFF0A1F10);
const _kCardBg = Color(0xFF0D2B1A);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kLabel = Color(0xFFCCDDCC);
const _kIconBg = Color(0xFF143D1E);

class ProfileScreen extends ConsumerStatefulWidget {
  final VoidCallback? onMenuTap;
  const ProfileScreen({super.key, this.onMenuTap});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();

  bool _isLoading = true;
  String _firstName = '';
  String _lastName = '';
  FarmerStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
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
          _lastName = profile?.lastName ?? currentUser?.lastName ?? '';
          _nameCtrl.text = '$_firstName $_lastName'.trim();
          _emailCtrl.text = profile?.email ?? currentUser?.email ?? '';
          _phoneCtrl.text = profile?.phoneNumber ?? '';
          _locationCtrl.text = profile?.organization ?? '';
          _stats = stats;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final currentUser = ref.read(currentUserProvider).valueOrNull;
    if (currentUser != null && currentUser.isAdmin) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Admin profiles are managed on the server', style: GoogleFonts.dmSans(color: Colors.white)),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    final phoneError = Helpers.validatePhone(_phoneCtrl.text);
    if (phoneError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(phoneError, style: GoogleFonts.dmSans(color: Colors.white)),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    try {
      final nameParts = _nameCtrl.text.trim().split(' ');
      await ref.read(userServiceProvider).updateFarmerProfile({
        'firstName': nameParts.isNotEmpty ? nameParts.first : '',
        'lastName': nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
        'phoneNumber': _phoneCtrl.text.trim(),
        'organization': _locationCtrl.text.trim(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Profile updated successfully', style: GoogleFonts.dmSans(color: Colors.white)),
            backgroundColor: _kPrimary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save: $e', style: GoogleFonts.dmSans(color: Colors.white)),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();
  void _closeDrawer() => _scaffoldKey.currentState?.closeDrawer();

  void _navigateFromDrawer(DashboardSection section) {
    _closeDrawer();
    switch (section) {
      case DashboardSection.overview:
      case DashboardSection.analytics:
      case DashboardSection.profileSettings:
      case DashboardSection.admin:
        context.go('/overview');
        return;
      case DashboardSection.agricultureAI:
        context.push('/agriculture');
        return;
      case DashboardSection.aquacultureAI:
        context.push('/aquaculture');
        return;
      case DashboardSection.weatherAI:
        context.go('/weather/forecast');
        return;
      case DashboardSection.energyAI:
        context.go('/energy/monitoring');
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _kBg,
      drawer: widget.onMenuTap == null
          ? DashboardDrawer(
              selectedSection: DashboardSection.profileSettings,
              onSectionSelected: _navigateFromDrawer,
              onClose: _closeDrawer,
              onHome: () => context.go('/dashboard'),
              onLogout: () {
                _closeDrawer();
                context.go('/login');
              },
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            DashboardTopBar(onMenuTap: widget.onMenuTap ?? _openDrawer),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
                child: Column(
                  children: [
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.only(top: 60),
                        child: Center(child: CircularProgressIndicator(color: _kPrimary)),
                      )
                    else ...[
                      _ProfileHeroCard(
                        firstName: _firstName,
                        lastName: _lastName,
                        stats: _stats,
                      ),
                      const SizedBox(height: 20),
                      _PersonalInfoCard(
                        nameCtrl: _nameCtrl,
                        emailCtrl: _emailCtrl,
                        phoneCtrl: _phoneCtrl,
                        locationCtrl: _locationCtrl,
                        onSave: _saveChanges,
                      ),
                    ],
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

// ── Profile hero card ─────────────────────────────────────────────
class _ProfileHeroCard extends StatelessWidget {
  final String firstName;
  final String lastName;
  final FarmerStats? stats;

  const _ProfileHeroCard({
    required this.firstName,
    required this.lastName,
    this.stats,
  });

  @override
  Widget build(BuildContext context) {
    final initials = '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'.toUpperCase();
    final fullName = '${firstName.trim()} ${lastName.trim()}'.trim();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(20),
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
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // ── Avatar row ───────────────────────────────────────
          Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 74,
                    height: 74,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF3A8C2F), Color(0xFF2E7D32)],
                      ),
                      border: Border.all(color: const Color(0xFF4CAF50), width: 2),
                    ),
                    child: Center(
                      child: Text(
                        initials.isEmpty ? 'U' : initials,
                        style: GoogleFonts.dmSans(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 1,
                    bottom: 1,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: _kPrimary,
                        shape: BoxShape.circle,
                        border: Border.all(color: _kCardBg, width: 2),
                      ),
                      child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 11),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fullName.isEmpty ? 'Agromind User' : fullName,
                      style: GoogleFonts.dmSans(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 7),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _kPrimary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _kPrimary.withValues(alpha: 0.45), width: 1),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.check_circle_rounded, color: _kPrimary, size: 12),
                          const SizedBox(width: 5),
                          Text('Verified account',
                              style: GoogleFonts.dmSans(color: _kPrimary, fontSize: 11, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ── Stats grid — real data from API ───────────────────
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.4,
            children: [
              _StatTile(
                value: stats != null ? _fmt(stats!.totalPredictions) : '—',
                label: 'Total Predictions',
              ),
              _StatTile(
                value: stats != null ? '${stats!.conversations}' : '—',
                label: 'AI Chats',
              ),
              _StatTile(
                value: stats != null ? '${stats!.agriculturePredictions}' : '—',
                label: 'Agriculture AI',
              ),
              _StatTile(
                value: stats != null ? '${stats!.aquaculturePredictions}' : '—',
                label: 'Aquaculture AI',
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _fmt(int v) {
    if (v >= 1000) return '${(v / 1000).toStringAsFixed(1)}k';
    return '$v';
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  const _StatTile({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2D6B3E), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4CAF50).withValues(alpha: 0.10),
            blurRadius: 14,
            spreadRadius: -2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              value,
              style: GoogleFonts.jetBrainsMono(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1.0,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(height: 1),
          Center(
            child: Text(
              label,
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 11, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Personal Information card ─────────────────────────────────────
class _PersonalInfoCard extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController locationCtrl;
  final VoidCallback onSave;

  const _PersonalInfoCard({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.phoneCtrl,
    required this.locationCtrl,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(20),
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
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Card header ──────────────────────────────────────
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: _kIconBg, borderRadius: BorderRadius.circular(11)),
                child: const Icon(Icons.person_outline_rounded, color: _kPrimary, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Personal Information',
                      style: GoogleFonts.dmSans(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
                  Text('Update your profile details',
                      style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12, fontWeight: FontWeight.w400)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          _FieldLabel('Full Name'),
          const SizedBox(height: 8),
          _ProfileField(ctrl: nameCtrl, icon: Icons.person_outline_rounded),
          const SizedBox(height: 16),
          _FieldLabel('Email Address'),
          const SizedBox(height: 8),
          _ProfileField(ctrl: emailCtrl, icon: Icons.mail_outline_rounded, keyboardType: TextInputType.emailAddress, readOnly: true),
          const SizedBox(height: 16),
          _FieldLabel('Phone Number'),
          const SizedBox(height: 8),
          _ProfileField(ctrl: phoneCtrl, icon: Icons.phone_outlined, keyboardType: TextInputType.phone),
          const SizedBox(height: 16),
          _FieldLabel('Organization / Location'),
          const SizedBox(height: 8),
          _ProfileField(ctrl: locationCtrl, icon: Icons.location_on_outlined),
          const SizedBox(height: 26),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: onSave,
              icon: const Icon(Icons.save_outlined, size: 18),
              label: Text('Save Changes',
                  style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w600)),
              style: ElevatedButton.styleFrom(
                backgroundColor: _kPrimary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Field label ───────────────────────────────────────────────────
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.dmSans(color: _kLabel, fontSize: 13, fontWeight: FontWeight.w500),
    );
  }
}

// ── Input field ───────────────────────────────────────────────────
class _ProfileField extends StatelessWidget {
  final TextEditingController ctrl;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool readOnly;

  const _ProfileField({
    required this.ctrl,
    required this.icon,
    this.keyboardType,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ctrl,
      keyboardType: keyboardType,
      readOnly: readOnly,
      inputFormatters: keyboardType == TextInputType.phone
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(11),
            ]
          : null,
      style: GoogleFonts.dmSans(
        color: readOnly ? const Color(0xFF7A9A7A) : Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: _kSubtle, size: 18),
        filled: true,
        fillColor: readOnly ? const Color(0xFF0A1A0D) : const Color(0xFF0D2B1A),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: readOnly ? const Color(0xFF1A3020) : const Color(0xFF2D6B3E), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _kPrimary, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2D6B3E), width: 1),
        ),
      ),
    );
  }
}

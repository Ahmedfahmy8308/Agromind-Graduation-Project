/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../dependency_injection.dart';

const _kFieldBg = Color(0xFF0D2B1A);
const _kFieldBorder = Color(0xFF2A5C2A);
const _kWhite = Colors.white;
const _kSubtitle = Color(0xFF7A9A7A);
const _kLabel = Color(0xFFCCDDCC);
const _kPlaceholder = Color(0xFF4A6E4A);
const _kLink = Color(0xFF4CAF50);

/// Handles `/reset-password?email=&token=` (from forgot-password email link or OTP verification redirect).
class ResetPasswordScreen extends ConsumerStatefulWidget {
  final String email;
  final String? token;

  const ResetPasswordScreen({super.key, required this.email, this.token});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_passwordCtrl.text != _confirmCtrl.text) {
      Helpers.showError(context, 'Passwords do not match');
      return;
    }

    final email = widget.email.trim();
    final token = widget.token?.trim() ?? '';

    if (email.isEmpty) {
      Helpers.showError(
        context,
        'Reset email not found. Please restart recovery.',
      );
      return;
    }
    if (token.isEmpty) {
      Helpers.showError(context, 'Verification token is missing.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await ref
          .read(authServiceProvider)
          .resetPassword(
            email: email,
            token: token,
            newPassword: _passwordCtrl.text,
            confirmPassword: _confirmCtrl.text,
          );
      if (mounted) {
        Helpers.showSuccess(
          context,
          'Password reset successfully. Please log in.',
        );
        context.go('/login');
      }
    } catch (e) {
      if (mounted) Helpers.showError(context, 'Reset failed: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/auth_background.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Image.asset(
                        'assets/images/Logo Section (2).png',
                        height: 70,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: 340,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF0D2B1A), Color(0xFF123524)],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: _kFieldBorder.withValues(alpha: 0.35),
                            width: 1,
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(32, 36, 32, 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                'Reset Password',
                                style: GoogleFonts.dmSans(
                                  color: _kWhite,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Center(
                              child: Text(
                                'Choose a strong new password for your account.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.dmSans(
                                  color: _kSubtitle,
                                  fontSize: 14,
                                  height: 1.45,
                                ),
                              ),
                            ),
                            if (widget.email.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Center(
                                child: Text(
                                  'Account: ${widget.email}',
                                  style: GoogleFonts.dmSans(
                                    color: _kSubtitle,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),

                            // New password
                            _AuthLabel('New Password'),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 52,
                              child: _AuthField(
                                controller: _passwordCtrl,
                                hint: '••••••••',
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscurePass,
                                validator: Helpers.validatePassword,
                                suffixIcon: GestureDetector(
                                  onTap:
                                      () => setState(
                                        () => _obscurePass = !_obscurePass,
                                      ),
                                  child: Icon(
                                    _obscurePass
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: _kSubtitle,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Confirm password
                            _AuthLabel('Confirm Password'),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 52,
                              child: _AuthField(
                                controller: _confirmCtrl,
                                hint: '••••••••',
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscureConfirm,
                                validator: (v) {
                                  if (v == null || v.isEmpty)
                                    return 'Please confirm password';
                                  if (v != _passwordCtrl.text)
                                    return 'Passwords do not match';
                                  return null;
                                },
                                suffixIcon: GestureDetector(
                                  onTap:
                                      () => setState(
                                        () =>
                                            _obscureConfirm = !_obscureConfirm,
                                      ),
                                  child: Icon(
                                    _obscureConfirm
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: _kSubtitle,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Submit button
                            Container(
                              width: double.infinity,
                              height: 52,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF2E7D32),
                                    Color(0xFF4CAF50),
                                    Color(0xFF388E3C),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _resetPassword,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  foregroundColor: _kWhite,
                                  disabledBackgroundColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                ),
                                child:
                                    _isLoading
                                        ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            color: _kWhite,
                                            strokeWidth: 2,
                                          ),
                                        )
                                        : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Update Password',
                                              style: GoogleFonts.dmSans(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(
                                              Icons.shield_outlined,
                                              size: 20,
                                            ),
                                          ],
                                        ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      GestureDetector(
                        onTap: () => context.go('/login'),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Back to ',
                              style: GoogleFonts.dmSans(
                                color: _kSubtitle,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'Login',
                              style: GoogleFonts.dmSans(
                                color: _kLink,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Reusable widgets ──────────────────────────────────────────────
class _AuthLabel extends StatelessWidget {
  final String text;
  const _AuthLabel(this.text);
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: GoogleFonts.dmSans(
      color: _kLabel,
      fontSize: 13,
      fontWeight: FontWeight.w500,
    ),
  );
}

class _AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  const _AuthField({
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.obscureText = false,
    this.validator,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      style: GoogleFonts.dmSans(color: _kWhite, fontSize: 13),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.dmSans(color: _kPlaceholder, fontSize: 13),
        prefixIcon:
            prefixIcon != null
                ? Icon(prefixIcon, color: _kSubtitle, size: 18)
                : null,
        suffixIcon:
            suffixIcon != null
                ? Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: suffixIcon,
                )
                : null,
        filled: true,
        fillColor: _kFieldBg,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 12,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0x1AFFFFFF), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _kLink, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }
}

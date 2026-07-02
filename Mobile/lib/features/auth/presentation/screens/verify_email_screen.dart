/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/helpers.dart';
import '../../../../dependency_injection.dart';

const _kFieldBg = Color(0xFF0D2B1A);
const _kFieldBorder = Color(0xFF2A5C2A);
const _kWhite = Colors.white;
const _kSubtitle = Color(0xFF7A9A7A);
const _kPlaceholder = Color(0xFF4A6E4A);
const _kLink = Color(0xFF4CAF50);

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({
    super.key,
    required this.email,
    this.userId,
    this.token,
    this.mode,
  });

  final String email;
  final String? userId;
  final String? token;
  final String? mode;

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  final _tokenController = TextEditingController();
  bool _busy = false;
  int _cooldown = 0;
  Timer? _cooldownTimer;
  bool _autoConfirmScheduled = false;

  @override
  void initState() {
    super.initState();
    if (widget.token != null && widget.token!.trim().isNotEmpty) {
      _tokenController.text = widget.token!.trim();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_autoConfirmScheduled) return;
      final uid = (widget.userId ?? widget.email).trim();
      final tok = widget.token?.trim();
      if (uid.isNotEmpty && tok != null && tok.isNotEmpty) {
        _autoConfirmScheduled = true;
        _confirm(uid: uid, tok: tok);
      }
    });
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _confirm({String? uid, String? tok}) async {
    final userId = (uid ?? widget.userId ?? widget.email).trim();
    final token = (tok ?? _tokenController.text).trim();
    if (userId.isEmpty || token.isEmpty) {
      Helpers.showError(context, 'Verification code is required.');
      return;
    }
    setState(() => _busy = true);
    try {
      if (widget.mode == 'reset') {
        final next = '/reset-password?email=${Uri.encodeQueryComponent(userId)}&token=${Uri.encodeQueryComponent(token)}';
        if (!mounted) return;
        context.go(next);
        return;
      }

      await ref.read(authServiceProvider).confirmEmail(userId: userId, token: token);
      if (!mounted) return;
      Helpers.showSuccess(context, 'Email verified successfully');

      // Auto-login using the password from the signup provider
      final password = ref.read(tempSignupPasswordProvider);
      if (password != null) {
        try {
          await ref.read(authStateProvider.notifier).login(widget.email, password);
        } catch (_) {
          // If login fails, they will just be redirected to the login screen by splash
        } finally {
          ref.read(tempSignupPasswordProvider.notifier).state = null;
        }
      }

      const next = '/';
      if (!mounted) return;
      context.go(next);
    } catch (e) {
      if (mounted) Helpers.showError(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resend() async {
    if (_cooldown > 0) return;
    final email = widget.email.trim();
    if (email.isEmpty) {
      Helpers.showError(context, 'Email address not available for resending.');
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(authServiceProvider).resendConfirmationEmail(email);
      if (!mounted) return;
      Helpers.showSuccess(context, 'Verification code resent. Check your email.');
      setState(() => _cooldown = 60);
      _cooldownTimer?.cancel();
      _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted) {
          t.cancel();
          return;
        }
        setState(() {
          _cooldown--;
          if (_cooldown <= 0) t.cancel();
        });
      });
    } catch (e) {
      if (mounted) Helpers.showError(context, '$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final emailLine = widget.email.trim().isEmpty ? 'your email' : widget.email.trim();
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/auth_background.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    Image.asset('assets/images/Logo Section (2).png', height: 70, fit: BoxFit.contain),
                    const SizedBox(height: 28),
                    Container(
                      width: 360,
                      constraints: const BoxConstraints(maxWidth: 400),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF0D2B1A), Color(0xFF123524)],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: _kFieldBorder.withValues(alpha: 0.35)),
                      ),
                      padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'Verify Your Email',
                              style: GoogleFonts.dmSans(
                                color: _kWhite,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Center(
                            child: Text(
                              'Enter the 6-digit code sent to\n$emailLine',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSans(color: _kSubtitle, fontSize: 14, height: 1.45),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Text(
                            'Verification Code',
                            style: GoogleFonts.dmSans(color: _kWhite, fontSize: 13, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _tokenController,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            textAlign: TextAlign.center,
                            style: GoogleFonts.dmSans(
                              color: _kWhite,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 8,
                            ),
                            decoration: InputDecoration(
                              counterText: '',
                              hintText: '••••••',
                              hintStyle: GoogleFonts.dmSans(color: _kPlaceholder, fontSize: 22, letterSpacing: 8),
                              filled: true,
                              fillColor: _kFieldBg,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0x1AFFFFFF)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFF4CAF50), width: 1.5),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF2E7D32), Color(0xFF4CAF50), Color(0xFF388E3C)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                onPressed: _busy ? null : () => _confirm(),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  foregroundColor: _kWhite,
                                  disabledBackgroundColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  elevation: 0,
                                ),
                                child: _busy
                                    ? const SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(strokeWidth: 2, color: _kWhite),
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text('Verify Code', style: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 16)),
                                          const SizedBox(width: 8),
                                          const Icon(Icons.check_circle_outline, size: 18),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: Column(
                              children: [
                                Text(
                                  "Didn't receive the code?",
                                  style: GoogleFonts.dmSans(color: _kSubtitle.withValues(alpha: 0.8), fontSize: 13),
                                ),
                                const SizedBox(height: 6),
                                TextButton.icon(
                                  onPressed: (_busy || _cooldown > 0) ? null : _resend,
                                  icon: Icon(
                                    Icons.refresh,
                                    size: 14,
                                    color: _cooldown > 0 ? _kSubtitle.withValues(alpha: 0.5) : _kLink,
                                  ),
                                  label: Text(
                                    _cooldown > 0 ? 'Resend in ${_cooldown}s' : 'Resend Code',
                                    style: GoogleFonts.dmSans(
                                      color: _cooldown > 0 ? _kSubtitle.withValues(alpha: 0.5) : _kLink,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextButton(
                                  onPressed: _busy ? null : () => context.go('/login'),
                                  child: Text(
                                    'Back to login',
                                    style: GoogleFonts.dmSans(
                                      color: _kSubtitle,
                                      fontSize: 14,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

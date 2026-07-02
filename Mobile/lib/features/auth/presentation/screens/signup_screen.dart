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
import '../../../../core/utils/helpers.dart';
import '../../../../dependency_injection.dart';
import '../../../auth/data/models/auth_models.dart';
// ────────────────────────────────────────────────────────────────
// Design constants
// ────────────────────────────────────────────────────────────────
const _kFieldBg = Color(0xFF0D2B1A);
const _kFieldBorder = Color(0xFF2A5C2A);
const _kGreen = Color(0xFF3A8C2F);
const _kWhite = Colors.white;
const _kSubtitle = Color(0xFF7A9A7A);
const _kLabel = Color(0xFFCCDDCC);
const _kPlaceholder = Color(0xFF4A6E4A);
const _kLink = Color(0xFF4CAF50);

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreedToTerms = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showDocumentSheet(String title, String content) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0D2B1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: _kFieldBorder.withValues(alpha: 0.35),
                    width: 1,
                  ),
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: _kSubtitle.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.dmSans(
                          color: _kWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: _kWhite, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      children: [
                        Text(
                          content,
                          style: GoogleFonts.dmSans(
                            color: _kSubtitle,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _signup() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!_agreedToTerms) {
      Helpers.showError(
        context,
        'Please agree to the Terms and Privacy Policy',
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final nameParts = _nameController.text.trim().split(' ');
      final firstName = nameParts.first;
      final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : 'User';

      await ref.read(authServiceProvider).register(
        RegisterRequest(
          firstName: firstName,
          lastName: lastName,
          email: _emailController.text.trim(),
          password: _passwordController.text,
          phoneNumber: _phoneController.text.trim(),
        ),
      );

      if (mounted) {
        ref.read(tempSignupPasswordProvider.notifier).state = _passwordController.text;
        Helpers.showSuccess(context, 'Account created. Confirm your email to sign in.');
        final email = Uri.encodeQueryComponent(_emailController.text.trim());
        context.go('/verify-email?email=$email');
      }
    } catch (e) {
      if (mounted) {
        Helpers.showError(context, 'Signup failed: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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
                      // Logo image
                      Image.asset(
                        'assets/images/Logo Section (2).png',
                        height: 70,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 10),

                      // Container directly below logo with no spacing
                      Container(
                        width: 340,
                        constraints: const BoxConstraints(minHeight: 700),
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
                        padding: const EdgeInsets.fromLTRB(40, 40, 40, 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                'Create Your Account',
                                style: GoogleFonts.dmSans(
                                  color: _kWhite,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Join the future of AI-driven\nagriculture',
                              style: GoogleFonts.dmSans(
                                color: _kSubtitle,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              'Full Name',
                              style: GoogleFonts.dmSans(
                                color: _kLabel,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 50,
                              child: _SignupField(
                                controller: _nameController,
                                hint: 'Enter your full name',
                                validator:
                                    (value) =>
                                        Helpers.validateRequired(value, 'Name'),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Email Address',
                              style: GoogleFonts.dmSans(
                                color: _kLabel,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 50,
                              child: _SignupField(
                                controller: _emailController,
                                hint: 'farmer@agromind.ai',
                                prefixIcon: Icons.mail_outline_rounded,
                                keyboardType: TextInputType.emailAddress,
                                validator: Helpers.validateEmail,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Phone',
                              style: GoogleFonts.dmSans(
                                color: _kLabel,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 50,
                              child: _SignupField(
                                controller: _phoneController,
                                hint: '01xxxxxxxxx',
                                prefixIcon: Icons.phone_android_outlined,
                                keyboardType: TextInputType.phone,
                                validator: Helpers.validatePhone,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Password',
                              style: GoogleFonts.dmSans(
                                color: _kLabel,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 50,
                              child: _SignupField(
                                controller: _passwordController,
                                hint: '••••••••',
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscurePassword,
                                validator: Helpers.validatePassword,
                                suffixIcon: GestureDetector(
                                  onTap:
                                      () => setState(
                                        () =>
                                            _obscurePassword =
                                                !_obscurePassword,
                                      ),
                                  child: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: _kSubtitle,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: Checkbox(
                                    value: _agreedToTerms,
                                    onChanged:
                                        (v) => setState(
                                          () => _agreedToTerms = v ?? false,
                                        ),
                                    side: const BorderSide(
                                      color: _kFieldBorder,
                                      width: 1.5,
                                    ),
                                    fillColor: WidgetStateProperty.resolveWith(
                                      (states) =>
                                          states.contains(WidgetState.selected)
                                              ? _kGreen
                                              : Colors.transparent,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.dmSans(
                                        color: _kLabel,
                                        fontSize: 13,
                                        height: 1.5,
                                      ),
                                      children: [
                                        const TextSpan(text: 'I agree to the '),
                                        WidgetSpan(
                                          child: GestureDetector(
                                            onTap: () => _showDocumentSheet('Terms of Service', _kTermsOfServiceContent),
                                            child: Text(
                                              'Terms of Service',
                                              style: GoogleFonts.dmSans(
                                                color: _kLink,
                                                fontSize: 13,
                                                height: 1.5,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const TextSpan(text: ' and '),
                                        WidgetSpan(
                                          child: GestureDetector(
                                            onTap: () => _showDocumentSheet('Privacy Policy', _kPrivacyPolicyContent),
                                            child: Text(
                                              'Privacy Policy',
                                              style: GoogleFonts.dmSans(
                                                color: _kLink,
                                                fontSize: 13,
                                                height: 1.5,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const TextSpan(text: '.'),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            Container(
                              width: double.infinity,
                              height: 50,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF2E7D32),
                                    Color(0xFF4CAF50),
                                    Color(0xFF388E3C),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _signup,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  foregroundColor: _kWhite,
                                  disabledBackgroundColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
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
                                              'Sign Up',
                                              style: GoogleFonts.dmSans(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(
                                              Icons.arrow_forward_rounded,
                                              size: 20,
                                            ),
                                          ],
                                        ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: GoogleFonts.dmSans(
                              color: _kSubtitle,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => context.go('/login'),
                            child: Text(
                              'Login',
                              style: GoogleFonts.dmSans(
                                color: _kLink,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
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

// ────────────────────────────────────────────────────────────────
// Reusable text field — private to this file
// ────────────────────────────────────────────────────────────────
class _SignupField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  const _SignupField({
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: keyboardType == TextInputType.phone
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(11),
            ]
          : null,
      style: GoogleFonts.dmSans(color: _kWhite, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.dmSans(color: _kPlaceholder, fontSize: 14),
        prefixIcon:
            prefixIcon != null
                ? Icon(prefixIcon, color: _kSubtitle, size: 20)
                : null,
        prefixIconConstraints:
            prefixIcon != null
                ? const BoxConstraints(minWidth: 32, minHeight: 20)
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
        contentPadding: EdgeInsets.symmetric(
          vertical: 16,
          horizontal: prefixIcon != null ? 8 : 12,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0x1AFFFFFF), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0x1AFFFFFF), width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────
// Legal texts constants
// ────────────────────────────────────────────────────────────────

const _kTermsOfServiceContent = '''
Welcome to Agromind! By using our mobile application, you agree to comply with and be bound by the following terms of service. Please review them carefully.

1. Acceptance of Agreement
You agree to the terms and conditions outlined in this Terms of Service Agreement ("Agreement") with respect to our application. This Agreement constitutes the entire and only agreement between us and you, and supersedes all prior agreements.

2. Description of Service
Agromind provides AI-driven agriculture and aquaculture recommendation systems, smart irrigation guidance, crop disease detection, aquaculture water quality monitoring, energy efficiency analysis, and a specialized LLM chatbot to help farmers and fishers maximize yields.

3. Registration
To access the services, you must register for an account by providing a valid name, email address, phone number, and a strong password. You are responsible for maintaining the confidentiality of your account credentials.

4. Use of AI and LLM Services
The predictions, advice, and recommendations generated by our AI models (including the chatbot) are intended for educational and general guidance purposes only. They do not constitute official professional agricultural advice. Users are responsible for validating recommendations against local environment realities and consulting local agricultural authorities when necessary.

5. Restrictions on Use
You agree not to use the application to upload malicious files, abuse system APIs, or attempt unauthorized access to other users' accounts or data.

6. Changes to Terms
We reserve the right to modify these terms at any time. Your continued use of the application following any modifications will constitute your acceptance of such changes.
''';

const _kPrivacyPolicyContent = '''
At Agromind, your privacy is a top priority. This Privacy Policy describes how we collect, use, and protect your personal information when using our mobile application.

1. Information We Collect
- Personal Information: When registering, we collect your name, email address, phone number, and password.
- Device Data: We collect session-related device information to secure multi-device sessions.
- Farm Data: We store agriculture parameters (crop type, soil type, temperature, humidity, rainfall, nitrogen, etc.) and aquaculture data (fish measurements, water quality parameters) that you submit to generate AI predictions.
- Chat Conversations: Conversations with our LLM chatbot are processed to generate answers.

2. How We Use Information
We use your information to:
- Provide and improve our AI recommendation systems.
- Authenticate and manage user sessions securely.
- Generate crop disease diagnoses, water quality predictions, and fertilization optimization.
- Communicate important updates or support information.

3. Data Sharing
We do not sell, rent, or trade your personal information to third parties. We only share data with secure backend services under our control to process AI calculations and chatbot queries.

4. Data Security
We implement strict industry-standard security measures, including HTTPS encryption for all API calls and HTTP-only cookies on our web portals, to prevent unauthorized access, alteration, or destruction of your data.

5. Your Rights
You can edit your profile information or contact support to request deletion of your account and related data at any time.
''';


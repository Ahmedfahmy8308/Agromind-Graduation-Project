/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ──────────────────────────────────────────────
// Data model for one onboarding page
// ──────────────────────────────────────────────
class _OnboardingData {
  final String background;
  final IconData icon;
  final Color iconColor;
  final String badge;
  final String title;
  final String description;

  const _OnboardingData({
    required this.background,
    required this.icon,
    required this.iconColor,
    required this.badge,
    required this.title,
    required this.description,
  });
}

const List<_OnboardingData> _pages = [
  _OnboardingData(
    background: 'assets/images/Plants.png',
    icon: Icons.eco,
    iconColor: Color(0xFF3A8C2F),
    badge: '7 AI Models',
    title: 'Agriculture Intelligence',
    description:
        'Crop disease detection, yield prediction, soil analysis powered by computer vision.',
  ),
  _OnboardingData(
    background: 'assets/images/sea.png',
    icon: FontAwesomeIcons.fish,
    iconColor: Color(0xFF26C6DA),
    badge: '7 AI Models',
    title: 'Aquaculture Intelligence',
    description:
        'Real-time monitoring of water quality, fish health, and pond ecosystems with precision AI.',
  ),
  _OnboardingData(
    background: 'assets/images/weather.png',
    icon: Icons.cloud,
    iconColor: Color(0xFFFFB300),
    badge: '4 AI Models',
    title: 'Weather & Environment',
    description:
        'Hyper-local forecasting and climate risk models for optimal farm decision-making.',
  ),
  _OnboardingData(
    background: 'assets/images/energy.png',
    icon: Icons.bolt,
    iconColor: Color(0xCC714836),
    badge: '2 AI Models',
    title: 'Energy & Resource FarmEnergyConsumption',
    description:
        'Monitor and optimize energy consumption across your farm with intelligent automation.',
  ),
  _OnboardingData(
    background: 'assets/images/llm.png',
    icon: Icons.smart_toy,
    iconColor: Color(0xFF7E57C2),
    badge: 'LLM Router',
    title: 'LLM Cognitive Layer',
    description:
        'Multilingual AI advisors with professional prompt-engineered recommendations for every farmer.',
  ),
];

// ──────────────────────────────────────────────
// Onboarding Screen
// ──────────────────────────────────────────────
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Slide-button state
  double _dragOffset = 0;
  bool _isSliding = false;

  // Button track constraints
  static const double _buttonSize = 56;
  static const double _trackHeight = 64;
  static const double _trackPadding = 4;

  void _nextPage() async {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // Mark onboarding as completed so future launches go straight to login
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasSeenOnboarding', true);
      if (mounted) context.go('/signup');
    }
  }

  void _onDragUpdate(DragUpdateDetails details, double trackWidth) {
    final maxOffset = trackWidth - _buttonSize - _trackPadding * 2;
    setState(() {
      _dragOffset = (_dragOffset + details.delta.dx).clamp(0.0, maxOffset);
      _isSliding = true;
    });
  }

  void _onDragEnd(DragEndDetails details, double trackWidth) {
    final maxOffset = trackWidth - _buttonSize - _trackPadding * 2;
    if (_dragOffset >= maxOffset * 0.75) {
      // Threshold reached → advance
      setState(() => _dragOffset = maxOffset);
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) {
          setState(() {
            _dragOffset = 0;
            _isSliding = false;
          });
          _nextPage();
        }
      });
    } else {
      // Snap back
      setState(() {
        _dragOffset = 0;
        _isSliding = false;
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;

    // Responsive logo dimensions
    final logoWidth = (screenWidth * 0.4).clamp(150.0, 283.0);
    final logoHeight = (logoWidth * 227 / 283).clamp(100.0, 227.0);
    final logoTop = screenHeight * 0.08;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // ── PageView of backgrounds + cards ──
          PageView.builder(
            controller: _pageController,
            physics:
                const NeverScrollableScrollPhysics(), // slide button navigates
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: _pages.length,
            itemBuilder:
                (context, index) => _OnboardingPage(data: _pages[index]),
          ),

          // ── AgroMind logo — responsive sizing and positioning ──
          Positioned(
            top: logoTop,
            left: (screenWidth - logoWidth) / 2,
            width: logoWidth,
            height: logoHeight,
            child: Image.asset(
              'assets/images/agromind.png',
              fit: BoxFit.contain,
              alignment: Alignment.center,
            ),
          ),

          // ── Responsive overlay: dots + slide button ──
          SafeArea(
            child: Column(
              children: [
                const Spacer(),

                // ── Page indicator dots ──
                Padding(
                  padding: EdgeInsets.only(bottom: screenHeight * 0.03),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.01,
                        ),
                        width: i == _currentPage ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color:
                              i == _currentPage
                                  ? _pages[_currentPage].iconColor
                                  : Colors.white.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Bottom row: back arrow + slide track ──
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    screenWidth * 0.06,
                    0,
                    screenWidth * 0.06,
                    screenHeight * 0.05,
                  ),
                  child: Row(
                    children: [
                      // Back arrow — visible on pages 1-4
                      AnimatedOpacity(
                        opacity: _currentPage > 0 ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 250),
                        child: GestureDetector(
                          onTap:
                              _currentPage > 0
                                  ? () {
                                    _pageController.previousPage(
                                      duration: const Duration(
                                        milliseconds: 400,
                                      ),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                  : null,
                          child: Container(
                            width: _buttonSize,
                            height: _buttonSize,
                            margin: EdgeInsets.only(right: screenWidth * 0.03),
                            child: const Icon(
                              Icons.chevron_left_rounded,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                      ),

                      // Slide track
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final trackWidth = constraints.maxWidth;
                            final maxOffset =
                                trackWidth - _buttonSize - _trackPadding * 2;
                            final accentColor = _pages[_currentPage].iconColor;

                            return Container(
                              height: _trackHeight,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(
                                  _trackHeight / 2,
                                ),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  width: 1,
                                ),
                              ),
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  // Label fades as button slides
                                  Positioned.fill(
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Opacity(
                                        opacity: (1 - (_dragOffset / maxOffset))
                                            .clamp(0.0, 1.0),
                                        child: Text(
                                          _currentPage == _pages.length - 1
                                              ? 'Swipe to get started  →'
                                              : 'Swipe to continue  →',
                                          style: TextStyle(
                                            color: Colors.white.withValues(
                                              alpha: 0.7,
                                            ),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Draggable arrow button
                                  AnimatedPositioned(
                                    duration:
                                        _isSliding
                                            ? Duration.zero
                                            : const Duration(milliseconds: 300),
                                    curve: Curves.easeOut,
                                    left: _trackPadding + _dragOffset,
                                    child: GestureDetector(
                                      onHorizontalDragUpdate:
                                          (d) => _onDragUpdate(d, trackWidth),
                                      onHorizontalDragEnd:
                                          (d) => _onDragEnd(d, trackWidth),
                                      child: Container(
                                        width: _buttonSize,
                                        height: _buttonSize,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: accentColor,
                                          boxShadow: [
                                            BoxShadow(
                                              color: accentColor.withValues(
                                                alpha: 0.4,
                                              ),
                                              blurRadius: 12,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.arrow_forward_rounded,
                                          color: Colors.white,
                                          size: 26,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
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
    );
  }
}

// ──────────────────────────────────────────────
// Single page widget
// ──────────────────────────────────────────────
class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;

    // Responsive card dimensions
    final cardWidth = (screenWidth - 48).clamp(280.0, 343.0);
    final cardHeight = (cardWidth * 371 / 343).clamp(340.0, 500.0);
    final cardPaddingHorizontal = (screenWidth - cardWidth) / 2;

    // Scale content based on card width relative to design (343px)
    final scale = cardWidth / 343;

    // Responsive spacing within card
    final iconContainerSize = (48 * scale).clamp(40.0, 56.0);
    final badgeHeight = (30 * scale).clamp(26.0, 36.0);
    final badgeWidth = (140 * scale).clamp(120.0, 160.0);
    final iconSize = (28 * scale).clamp(24.0, 32.0);

    // Responsive text sizes
    final titleFontSize = (25 * scale).clamp(18.0, 28.0);
    final descriptionFontSize = (20 * scale).clamp(16.0, 23.0);
    final badgeFontSize = (13 * scale).clamp(11.0, 14.0);

    // Responsive spacing
    final iconTopPos = (26.67 * scale).clamp(18.0, 32.0);
    final iconLeftPos = (24.67 * scale).clamp(18.0, 30.0);
    final titleTopPos = (152 * scale).clamp(100.0, 170.0);
    final descriptionTopPos = (211 * scale).clamp(140.0, 240.0);

    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image
        Image.asset(data.background, fit: BoxFit.cover),

        // Card — centered and responsive
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: cardPaddingHorizontal),
            child: SizedBox(
              width: cardWidth,
              height: cardHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x4D000000),
                      offset: Offset(0, 8),
                      blurRadius: 32,
                    ),
                  ],
                ),
                child: CustomPaint(
                  foregroundPainter: _CardBorderPainter(color: data.iconColor),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.all(Radius.circular(16)),
                        ),
                        child: Stack(
                          children: [
                            // ── Icon ──
                            Positioned(
                              top: iconTopPos,
                              left: iconLeftPos,
                              child: Container(
                                width: iconContainerSize,
                                height: iconContainerSize,
                                decoration: BoxDecoration(
                                  color: data.iconColor.withValues(alpha: 0.20),
                                  borderRadius: BorderRadius.circular(
                                    iconContainerSize * 0.3,
                                  ),
                                ),
                                child: Icon(
                                  data.icon,
                                  color: data.iconColor,
                                  size: iconSize,
                                ),
                              ),
                            ),

                            // ── Badge ──
                            Positioned(
                              top: iconTopPos + iconContainerSize + 14,
                              left: iconLeftPos,
                              child: Container(
                                width: badgeWidth,
                                height: badgeHeight,
                                decoration: BoxDecoration(
                                  color: data.iconColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(9999),
                                  border: Border.all(
                                    color: data.iconColor.withValues(
                                      alpha: 0.45,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  data.badge,
                                  style: GoogleFonts.dmSans(
                                    color: data.iconColor,
                                    fontSize: badgeFontSize,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                            ),

                            // ── Title ──
                            Positioned(
                              top: titleTopPos,
                              left: iconLeftPos,
                              right: iconLeftPos,
                              child: Text(
                                data.title,
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: titleFontSize,
                                  fontWeight: FontWeight.w600,
                                  height: 1.0,
                                  letterSpacing: 0,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            // ── Description ──
                            Positioned(
                              top: descriptionTopPos,
                              left: iconLeftPos,
                              right: iconLeftPos,
                              bottom: iconLeftPos,
                              child: Text(
                                data.description,
                                style: GoogleFonts.dmSans(
                                  color: Colors.white.withValues(alpha: 0.75),
                                  fontSize: descriptionFontSize,
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                  letterSpacing: 0,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────
// Asymmetric rounded-rect border painter.
// Top edge: full opacity, 2.67 px.
// Other edges: 40 % opacity, 0.67 px.
// ──────────────────────────────────────────────
class _CardBorderPainter extends CustomPainter {
  final Color color;
  const _CardBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const r = 16.0;
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(r),
    );

    // 1. Thin border all the way around (sides + bottom)
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color.withValues(alpha: 0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.67,
    );

    // 2. Overdraw top arc with thick accent stroke
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, r + 1.34));
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.67,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CardBorderPainter old) => old.color != color;
}

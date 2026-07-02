/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../dependency_injection.dart';
import '../../data/models/llm_models.dart';

const _kBg = Color(0xFF03160A);
const _kCardBg = Color(0x730F2319);
const _kBorder = Color(0x1FFFFFFF);
const _kMuted = Color(0x8CFFFFFF);
const _kGreen = Color(0xFF4CAF50);

// ── Accent colors per module ──────────────────────────────────────
const _kAgriculture = Color(0xFF4CAF50);
const _kAquaculture = Color(0xFF00B4D8);
const _kWeather = Color(0xFFE07535);
const _kEnergy = Color(0xFFa99185);

/// Chat Hub — shows conversation history + 4 themed workspaces
class ChatThemeHubScreen extends ConsumerStatefulWidget {
  const ChatThemeHubScreen({super.key});

  @override
  ConsumerState<ChatThemeHubScreen> createState() => _ChatThemeHubScreenState();
}

class _ChatThemeHubScreenState extends ConsumerState<ChatThemeHubScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  List<ConversationResponse>? _conversations;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
    _loadConversations();
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  Future<void> _loadConversations() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await ref.read(llmCoreServiceProvider).getConversations();
      if (mounted) setState(() => _conversations = list);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _deleteConversation(String id) async {
    try {
      await ref.read(llmCoreServiceProvider).deleteConversation(id);
      _loadConversations();
    } catch (_) {}
  }

  Color _accentFor(String module) {
    switch (module.toLowerCase()) {
      case 'agriculture':
        return _kAgriculture;
      case 'aquaculture':
        return _kAquaculture;
      case 'weather':
        return _kWeather;
      case 'energy':
        return _kEnergy;
      default:
        return _kGreen;
    }
  }

  IconData _iconFor(String module) {
    switch (module.toLowerCase()) {
      case 'agriculture':
        return Icons.grass_rounded;
      case 'aquaculture':
        return Icons.water_rounded;
      case 'weather':
        return Icons.wb_cloudy_rounded;
      case 'energy':
        return Icons.bolt_rounded;
      default:
        return Icons.chat_bubble_outline_rounded;
    }
  }

  String _routeFor(String module) {
    switch (module.toLowerCase()) {
      case 'agriculture':
        return '/agriculture?chat=1';
      case 'aquaculture':
        return '/aquaculture?chat=1';
      case 'weather':
        return '/weather/forecast?chat=1';
      case 'energy':
        return '/energy/monitoring?chat=1';
      default:
        return '/agriculture?chat=1';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: const Color(0xFF04200E),
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text('AI Assistant',
            style: GoogleFonts.dmSans(fontWeight: FontWeight.w700, fontSize: 18)),
        bottom: TabBar(
          controller: _tab,
          indicatorColor: _kGreen,
          indicatorWeight: 2,
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFF5A7A5A),
          labelStyle: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 13),
          tabs: const [
            Tab(text: 'New Chat'),
            Tab(text: 'History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          // ── Tab 1: New Chat workspaces ─────────────────────────
          _NewChatTab(),

          // ── Tab 2: History ─────────────────────────────────────
          _buildHistoryTab(),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(color: _kGreen));
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off_rounded, color: Color(0xFF4A6A4A), size: 48),
              const SizedBox(height: 16),
              Text('Could not load conversations',
                  style: GoogleFonts.dmSans(color: _kMuted, fontSize: 14)),
              const SizedBox(height: 8),
              TextButton(
                onPressed: _loadConversations,
                child: Text('Retry', style: GoogleFonts.dmSans(color: _kGreen, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      );
    }

    final list = _conversations ?? [];

    if (list.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFF0F2319),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _kBorder),
                ),
                child: const Icon(Icons.forum_outlined, color: Color(0xFF4A6A4A), size: 32),
              ),
              const SizedBox(height: 20),
              Text('No conversations yet',
                  style: GoogleFonts.dmSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text('Start a new chat from the New Chat tab.',
                  style: GoogleFonts.dmSans(color: _kMuted, fontSize: 13)),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadConversations,
      color: _kGreen,
      backgroundColor: const Color(0xFF0F2319),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        itemCount: list.length,
        itemBuilder: (ctx, i) {
          final conv = list[i];
          final accent = _accentFor(conv.moduleContext);
          final icon = _iconFor(conv.moduleContext);
          final timeAgo = _timeAgo(conv.updatedAt);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Dismissible(
              key: Key(conv.id),
              direction: DismissDirection.endToStart,
              onDismissed: (_) => _deleteConversation(conv.id),
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.delete_rounded, color: Colors.red, size: 22),
              ),
              child: Material(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => context.go('${_routeFor(conv.moduleContext)}&conversationId=${conv.id}'),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _kBorder),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                                colors: [accent, accent.withValues(alpha: 0.6)]),
                          ),
                          child: Icon(icon, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                conv.title.isEmpty ? 'Untitled conversation' : conv.title,
                                style: GoogleFonts.dmSans(
                                    color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    margin: const EdgeInsets.only(right: 5),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: accent,
                                    ),
                                  ),
                                  Text(
                                    conv.moduleContext.isEmpty ? 'General' : conv.moduleContext,
                                    style: GoogleFonts.dmSans(
                                        color: accent, fontSize: 11, fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(width: 8),
                                  Text('• ${conv.messageCount} msg${conv.messageCount != 1 ? 's' : ''}',
                                      style: GoogleFonts.dmSans(color: _kMuted, fontSize: 11)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(timeAgo,
                                style: GoogleFonts.dmSans(color: _kMuted, fontSize: 10)),
                            const SizedBox(height: 4),
                            const Icon(Icons.chevron_right_rounded, color: _kMuted, size: 18),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

// ── New Chat Tab ──────────────────────────────────────────────────
class _NewChatTab extends StatelessWidget {
  static const _themes = <_ChatTheme>[
    _ChatTheme(
      title: 'Agriculture',
      subtitle: 'Crops, soil, and field decisions.',
      route: '/agriculture?chat=1',
      accent: _kAgriculture,
      icon: Icons.grass_rounded,
    ),
    _ChatTheme(
      title: 'Aquaculture',
      subtitle: 'Water quality, fish health, and ponds.',
      route: '/aquaculture?chat=1',
      accent: _kAquaculture,
      icon: Icons.water_rounded,
    ),
    _ChatTheme(
      title: 'Weather',
      subtitle: 'Rain, drought, and short-term outlook.',
      route: '/weather/forecast?chat=1',
      accent: _kWeather,
      icon: Icons.wb_cloudy_rounded,
    ),
    _ChatTheme(
      title: 'Energy',
      subtitle: 'Solar yield and farm consumption.',
      route: '/energy/monitoring?chat=1',
      accent: _kEnergy,
      icon: Icons.bolt_rounded,
    ),
  ];

  const _NewChatTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        Text(
          'Choose your workspace',
          style: GoogleFonts.playfairDisplay(
            fontSize: 26,
            fontWeight: FontWeight.w400,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Four themed AI advisors — same pipeline, different focus.',
          style: GoogleFonts.dmSans(fontSize: 13, color: _kMuted, height: 1.5),
        ),
        const SizedBox(height: 20),
        ..._themes.map(
          (t) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ThemeCard(theme: t),
          ),
        ),
      ],
    );
  }
}

class _ChatTheme {
  const _ChatTheme({
    required this.title,
    required this.subtitle,
    required this.route,
    required this.accent,
    required this.icon,
  });
  final String title;
  final String subtitle;
  final String route;
  final Color accent;
  final IconData icon;
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({required this.theme});
  final _ChatTheme theme;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _kCardBg,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: () => context.go(theme.route),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _kBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                      colors: [theme.accent, theme.accent.withValues(alpha: 0.6)]),
                ),
                child: Icon(theme.icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      theme.title,
                      style: GoogleFonts.dmSans(
                          fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(theme.subtitle,
                        style: GoogleFonts.dmSans(fontSize: 13, color: _kMuted, height: 1.4)),
                  ],
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: theme.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: theme.accent.withValues(alpha: 0.3), width: 1),
                ),
                child: Icon(Icons.arrow_forward_rounded, color: theme.accent, size: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

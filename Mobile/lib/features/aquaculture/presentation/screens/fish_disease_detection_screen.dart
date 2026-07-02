/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../core/utils/model_response_summary.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../../../core/widgets/simple_markdown_text.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../dependency_injection.dart';

// ────────────────────────────────────────────────────────────────
// Design constants — aquaculture teal/navy theme
// ────────────────────────────────────────────────────────────────
const _kBg = Color(0xFF06111A);
const _kCardBg = Color(0xFF0D1E2A);
const _kBorder = Color(0xFF1A3848);
const _kPrimary = Color(0xFF00B4D8);
const _kSubtle = Color(0xFF4A7A8A);
const _kFieldBorder = Color(0xFF1E4860);
const _kError = Color(0xFFEF5350);

class FishDiseaseDetectionScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const FishDiseaseDetectionScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<FishDiseaseDetectionScreen> createState() =>
      _FishDiseaseDetectionScreenState();
}

class _FishDiseaseDetectionScreenState
    extends ConsumerState<FishDiseaseDetectionScreen> {
  final _picker = ImagePicker();
  final ScrollController _scrollController = ScrollController();
  XFile? _pickedImage;
  int _historyToken = 0;

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked != null) {
      setState(() => _pickedImage = picked);
      ref.read(fishDiseaseDetectionViewModelProvider).reset();
    }
  }

  void _removeImage() {
    setState(() => _pickedImage = null);
    ref.read(fishDiseaseDetectionViewModelProvider).reset();
  }

  Future<void> _analyzeFish() async {
    if (_pickedImage == null) return;
    await ref
        .read(fishDiseaseDetectionViewModelProvider)
        .predict(_pickedImage!.path);
    setState(() {
      _historyToken++;
    });
    _scrollToOutput();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(fishDiseaseDetectionViewModelProvider);
    final loading = vm.loading;
    final result = vm.result;
    final error = vm.error;

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            DashboardTopBar(
              onMenuTap: widget.onMenuTap,
              menuBgColor: _kCardBg,
              menuBorderColor: _kBorder,
              avatarAccentColor: _kPrimary,
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Header ──────────────────────────────────
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: _kPrimary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.healing_outlined,
                              size: 16,
                              color: _kPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Fish Disease ',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Detection',
                                style: GoogleFonts.dmSans(
                                  color: _kPrimary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Upload a fish image to diagnose diseases through AI-powered computer vision analysis.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ── Upload card ─────────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF0D2535), Color(0xFF061420)],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _kFieldBorder, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: _kPrimary.withValues(alpha: 0.08),
                            blurRadius: 20,
                            spreadRadius: -2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FISH IMAGE UPLOAD',
                            style: GoogleFonts.dmSans(
                              color: _kPrimary,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 18),

                          if (_pickedImage != null)
                            _ImagePreview(
                              imagePath: _pickedImage!.path,
                              fileName: _pickedImage!.name,
                              onRemove: _removeImage,
                              onChangeImage: _pickImage,
                            )
                          else
                            _UploadDropZone(onTap: _pickImage),

                          const SizedBox(height: 22),

                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: ElevatedButton.icon(
                              onPressed:
                                  (_pickedImage == null || loading)
                                      ? null
                                      : () {
                                        Helpers.dismissKeyboard();
                                        _analyzeFish();
                                      },
                              icon:
                                  loading
                                      ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                      : const FaIcon(
                                        FontAwesomeIcons.fish,
                                        size: 16,
                                      ),
                              label: Text(
                                loading ? 'Analyzing…' : 'Analyze Fish',
                                style: GoogleFonts.dmSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _kPrimary,
                                foregroundColor: Colors.white,
                                disabledBackgroundColor: _kPrimary.withValues(
                                  alpha: 0.35,
                                ),
                                disabledForegroundColor: Colors.white
                                    .withValues(alpha: 0.5),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ── Error ────────────────────────────────────
                    if (error != null) ...[
                      const SizedBox(height: 20),
                      _ErrorCard(message: error),
                    ],

                    // ── Result ───────────────────────────────────
                    if (result != null) ...[
                      const SizedBox(height: 24),
                      _DiagnosisResultCard(result: result.result),
                      if (result.llmEnhancement != null) ...[
                        const SizedBox(height: 16),
                        _LlmCard(text: result.llmEnhancement!),
                      ],
                    ],
                    PredictionHistoryPanel(
                      title: 'Fish disease history',
                      accentColor: _kPrimary,
                      borderColor: _kBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(fishDiseaseDetectionServiceProvider)
                            .getHistory(page: page, pageSize: pageSize);
                        return PaginatedHistory<PredictionHistoryRecord>(
                          items:
                              history.items
                                  .map(
                                    (e) => PredictionHistoryRecord(
                                      id: e.id,
                                      createdAt: e.createdAt,
                                      aiResultJson: e.aiResultJson,
                                      llmEnhancement: e.llmEnhancement,
                                      imageUrl: e.imageUrl,
                                      inputJson: e.inputJson,
                                    ),
                                  )
                                  .toList(),
                          totalCount: history.totalCount,
                          page: history.page,
                          pageSize: history.pageSize,
                        );
                      },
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

// ── Upload drop zone ──────────────────────────────────────────────
class _UploadDropZone extends StatelessWidget {
  final VoidCallback onTap;
  const _UploadDropZone({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 280,
        decoration: BoxDecoration(
          color: _kCardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _kFieldBorder, width: 1.4),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF092233),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _kFieldBorder),
              ),
              child: const Icon(
                Icons.cloud_upload_outlined,
                color: _kPrimary,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tap to upload fish image',
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Supported: JPG, PNG, WEBP',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Image preview ────────────────────────────────────────────────
class _ImagePreview extends StatelessWidget {
  final String imagePath;
  final String fileName;
  final VoidCallback onRemove;
  final VoidCallback onChangeImage;
  const _ImagePreview({
    required this.imagePath,
    required this.fileName,
    required this.onRemove,
    required this.onChangeImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(
                File(imagePath),
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.image_outlined, color: _kSubtle, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                fileName,
                style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: onChangeImage,
              child: Text(
                'Change',
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Diagnosis result card ─────────────────────────────────────────
class _DiagnosisResultCard extends StatelessWidget {
  final dynamic result;
  const _DiagnosisResultCard({required this.result});

  // Unwrap the actual prediction data from wherever it lives:
  // - result['result'] if .NET wraps under a 'result' key
  // - result['data']   if the Python AI API wrapper {success, data, message} is passed through
  // - result itself    as fallback
  Map? get _inner {
    if (result is Map) {
      final m = result as Map;
      // Python AI API wrapper: {success, data: {predicted_disease, ...}, message}
      final data = m['data'];
      if (data is Map) return data;
      // .NET extra nesting: {result: {...}}
      final nested = m['result'];
      if (nested is Map) return nested;
      return m;
    }
    return null;
  }

  String _label() {
    if (result == null) return 'Result';
    final m = _inner;
    if (m != null) {
      // Try well-known disease name keys (snake_case + camelCase)
      final disease =
          m['predicted_disease'] ??
          m['predictedDisease'] ??
          m['predicted_class'] ??
          m['predictedClass'] ??
          m['prediction'] ??
          m['class'] ??
          m['label'] ??
          m['disease'] ??
          m['status'];
      if (disease != null) return disease.toString();
      // Fallback: return first non-null string value in the map
      for (final v in m.values) {
        if (v is String && v.trim().isNotEmpty) return v.trim();
      }
    }
    if (result is String) return result as String;
    return 'See details below';
  }

  double _confidence() {
    final m = _inner;
    if (m != null) {
      // .NET re-serializes with camelCase, check both snake_case and camelCase
      final raw =
          m['confidence'] ??
          m['confidence_score'] ??
          m['confidenceScore'] ??
          m['probability'];
      if (raw == null) return 0;
      final v = double.tryParse(raw.toString()) ?? 0;
      return v > 1 ? v : v * 100;
    }
    return 0;
  }

  String _description() {
    final m = _inner;
    if (m != null) {
      return m['description']?.toString() ??
          m['details']?.toString() ??
          m['message']?.toString() ??
          '';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final conf = _confidence();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D2535), Color(0xFF061420)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kFieldBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.15),
            blurRadius: 24,
            spreadRadius: -2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DIAGNOSIS RESULT',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _label(),
            style: GoogleFonts.dmSans(
              color: const Color.fromARGB(255, 80, 200, 217),
              fontSize: 32,
              fontWeight: FontWeight.w700,
              height: 1.0,
            ),
          ),
          if (conf > 0) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Model Confidence',
                    style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
                  ),
                ),
                Text(
                  '${Helpers.formatDouble(conf, fractionDigits: 1)}%',
                  style: GoogleFonts.dmSans(
                    color: _kPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: conf / 100,
                minHeight: 8,
                backgroundColor: _kBorder,
                valueColor: AlwaysStoppedAnimation<Color>(_kPrimary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── LLM Enhancement card ─────────────────────────────────────────
class _LlmCard extends StatelessWidget {
  final String text;
  const _LlmCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
       width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D2535), Color(0xFF061420)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kFieldBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.15),
            blurRadius: 24,
            spreadRadius: -2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome,
               color: const Color.fromRGBO(102, 210, 218, 1),
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'AI INSIGHTS',
                style: GoogleFonts.dmSans(
                color: const Color.fromRGBO(102, 210, 218, 1),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SimpleMarkdownText(
            text,
            baseStyle: GoogleFonts.dmSans(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Error card ────────────────────────────────────────────────────
class _ErrorCard extends StatelessWidget {
  final String message;
  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kError.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kError.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: _kError, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: GoogleFonts.dmSans(color: _kError, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

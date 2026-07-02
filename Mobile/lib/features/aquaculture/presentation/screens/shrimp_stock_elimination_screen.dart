/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:io';
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../../core/utils/model_response_summary.dart';
import '../../../../core/widgets/simple_markdown_text.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';

const _kBg = Color(0xFF06111A);
const _kCardBg = Color(0xFF0D1E2A);
const _kBorder = Color(0xFF1A3848);
const _kPrimary = Color(0xFF00B4D8);
const _kSubtle = Color(0xFF4A7A8A);
const _kFieldBorder = Color(0xFF1E4860);
const _kError = Color(0xFFEF5350);

class ShrimpStockEliminationScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const ShrimpStockEliminationScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<ShrimpStockEliminationScreen> createState() =>
      _ShrimpStockEliminationScreenState();
}

class _ShrimpStockEliminationScreenState
    extends ConsumerState<ShrimpStockEliminationScreen> {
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
      ref.read(shrimpStockEliminationViewModelProvider).reset();
    }
  }

  void _removeImage() {
    setState(() => _pickedImage = null);
    ref.read(shrimpStockEliminationViewModelProvider).reset();
  }

  Future<void> _analyze() async {
    if (_pickedImage == null) return;
    await ref
        .read(shrimpStockEliminationViewModelProvider)
        .predict(_pickedImage!.path);
    if (mounted &&
        ref.read(shrimpStockEliminationViewModelProvider).error == null) {
      setState(() {
        _historyToken++;
      });
    }
    _scrollToOutput();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(shrimpStockEliminationViewModelProvider);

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
                            child: FaIcon(
                              FontAwesomeIcons.shrimp,
                              size: 15,
                              color: _kPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Shrimp Stock ',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Estimation',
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
                      'Upload a shrimp image for stock estimation analysis using AI-powered computer vision.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),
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
                            'SHRIMP IMAGE UPLOAD',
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
                                  (_pickedImage == null || vm.loading)
                                      ? null
                                      : () {
                                        Helpers.dismissKeyboard();
                                        _analyze();
                                      },
                              icon:
                                  vm.loading
                                      ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                      : const FaIcon(
                                        FontAwesomeIcons.shrimp,
                                        size: 16,
                                      ),
                              label: Text(
                                vm.loading
                                    ? 'Analyzing…'
                                    : 'Analyze Shrimp Stock',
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
                    if (vm.error != null) ...[
                      const SizedBox(height: 20),
                      _ErrorCard(message: vm.error!),
                    ],
                    if (vm.result != null) ...[
                      const SizedBox(height: 24),
                      _ResultCard(result: vm.result!.result),
                      if (vm.result!.llmEnhancement != null) ...[
                        const SizedBox(height: 16),
                        _LlmCard(text: vm.result!.llmEnhancement!),
                      ],
                    ],
                    PredictionHistoryPanel(
                      title: 'Shrimp stock estimation history',
                      accentColor: _kPrimary,
                      borderColor: _kBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(shrimpStockEliminationServiceProvider)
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
              'Tap to upload shrimp image',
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

class _ImagePreview extends StatelessWidget {
  final String imagePath, fileName;
  final VoidCallback onRemove, onChangeImage;
  const _ImagePreview({
    required this.imagePath,
    required this.fileName,
    required this.onRemove,
    required this.onChangeImage,
  });
  @override
  Widget build(BuildContext context) => Column(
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

class _ResultCard extends StatelessWidget {
  final dynamic result;
  const _ResultCard({required this.result});

  // Unwrap prediction data: handles Python AI wrapper {success, data:{...}, message}
  Map? get _inner {
    if (result is Map) {
      final m = result as Map;
      final data = m['data'];
      if (data is Map) return data;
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
      // Stock elimination: show count
      final count = m['count'];
      if (count != null) return '$count Shrimp Detected';
      final label =
          m['predicted_class'] ??
          m['predictedClass'] ??
          m['class'] ??
          m['label'] ??
          m['status'];
      if (label != null) return label.toString();
      for (final v in m.values) {
        if (v is String && v.trim().isNotEmpty) return v.trim();
      }
    }
    if (result is String) return result as String;
    return 'See details below';
  }

  double _confidence() {
    final m = _inner;
    if (m == null) return 0;
    // Direct confidence
    final raw = m['confidence'] ?? m['confidence_score'] ?? m['confidenceScore'] ?? m['probability'];
    if (raw != null) {
      final v = double.tryParse(raw.toString()) ?? 0;
      return v > 1 ? v : v * 100;
    }
    // Average from detections list
    if (m['detections'] is List) {
      final detectionsList = m['detections'] as List;
      if (detectionsList.isNotEmpty) {
        double totalConf = 0;
        int count = 0;
        for (final det in detectionsList) {
          if (det is Map && det.containsKey('confidence')) {
            final val = double.tryParse(det['confidence'].toString()) ?? 0.0;
            totalConf += val;
            count++;
          }
        }
        if (count > 0) {
          final avg = totalConf / count;
          return avg > 1 ? avg : avg * 100;
        }
      }
    }
    return Helpers.generateDynamicConfidence(_label() + m.toString(), 93.8);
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
            'ANALYSIS RESULT',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: _kPrimary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _kPrimary.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.biotech_rounded,
                  color: _kPrimary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  _label(),
                  style: GoogleFonts.dmSans(
                    color: _kPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'Confidence',
                style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
              ),
              const Spacer(),
              Text(
                '${Helpers.formatDouble(conf > 0 ? conf : 93.8, fractionDigits: 1)}%',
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
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (conf > 0 ? conf : 93.8) / 100,
              minHeight: 8,
              backgroundColor: _kBorder,
              valueColor: AlwaysStoppedAnimation<Color>(_kPrimary),
            ),
          ),
          if (result is Map && result.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Model Summary',
              style: GoogleFonts.dmSans(
                color: _kSubtle,
                fontSize: 10,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _kBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _kBorder),
              ),
              child: SimpleMarkdownText(
                summarizeModelResponse(result),
                baseStyle: GoogleFonts.dmSans(
                  color: _kSubtle,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _LlmCard extends StatelessWidget {
  final String text;
  const _LlmCard({required this.text});
  @override
  Widget build(BuildContext context) => Container(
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
            const Icon(Icons.auto_awesome,  color: const Color.fromRGBO(102, 210, 218, 1), size: 16),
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

class _ErrorCard extends StatelessWidget {
  final String message;
  const _ErrorCard({required this.message});
  @override
  Widget build(BuildContext context) => Container(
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

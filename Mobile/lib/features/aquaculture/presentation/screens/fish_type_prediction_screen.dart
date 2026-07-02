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

import '../../../../core/utils/helpers.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../../../../dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../../core/widgets/simple_markdown_text.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';

// Design constants - aquaculture teal/navy theme
const _kBg = Color(0xFF06111A);
const _kCardBg = Color(0xFF0D1E2A);
const _kBorder = Color(0xFF1A3848);
const _kPrimary = Color(0xFF66D2DA);
const _kSubtle = Color(0xFF7BA3B0);
const _kFieldBorder = Color(0xFF1E4860);

class FishTypePredictionScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const FishTypePredictionScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<FishTypePredictionScreen> createState() =>
      _FishTypePredictionScreenState();
}

class _FishTypePredictionScreenState
    extends ConsumerState<FishTypePredictionScreen> {
  final ImagePicker _picker = ImagePicker();
  final ScrollController _scrollController = ScrollController();
  int _historyToken = 0;

  XFile? _pickedImage;
  bool _isPredicting = false;
  Map<String, String>? _result;

  void _scrollToOutput() =>
      Helpers.scrollToOutput(_scrollController, toStart: true);

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 2048,
      maxHeight: 2048,
      imageQuality: 90,
    );

    if (picked == null) return;
    setState(() {
      _pickedImage = picked;
      _result = null;
    });
  }

  void _removeImage() {
    setState(() {
      _pickedImage = null;
      _result = null;
    });
  }

  Future<void> _predictFishType() async {
    if (_pickedImage == null || _isPredicting) return;

    Helpers.dismissKeyboard();
    setState(() {
      _isPredicting = true;
      _result = null;
    });

    try {
      final service = ref.read(fishTypeDetectionServiceProvider);
      final res = await service.predict(_pickedImage!.path);

      String labelVal = 'Unknown';
      String description =
          res.llmEnhancement ??
          'Classified fish species from image using computer vision model.';
      String confidence = '85';

      final rawData = res.result;
      if (rawData is Map) {
        final data = rawData['data'] is Map ? rawData['data'] : rawData;
        labelVal =
            (data['predicted_fish'] ??
                    data['predicted_class'] ??
                    data['class'] ??
                    data['label'] ??
                    rawData['predicted_fish'] ??
                    rawData['predicted_class'] ??
                    rawData['class'] ??
                    rawData['label'] ??
                    labelVal)
                .toString();
        final confVal = data['confidence'] ?? rawData['confidence'];
        if (confVal != null) {
          final double val = double.tryParse(confVal.toString()) ?? 85;
          final double scaled = (val <= 1.0 && val >= 0) ? (val * 100) : val;
          confidence = scaled.toString();
        }
      } else if (rawData != null) {
        labelVal = rawData.toString();
      }

      if (!mounted) return;
      setState(() {
        _isPredicting = false;
        _historyToken++;
        _result = {
          'label': labelVal,
          'description': description,
          'confidence': confidence,
          'llmEnhancement': res.llmEnhancement ?? '',
        };
      });
      _scrollToOutput();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isPredicting = false;
        _result = {
          'label': 'Error',
          'description': e.toString().replaceAll('Exception:', '').trim(),
          'confidence': '0',
          'llmEnhancement': '',
        };
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: _kPrimary.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.fishFins,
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
                                text: 'Fish Type ',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 39 / 2,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Prediction',
                                style: GoogleFonts.dmSans(
                                  color: _kPrimary,
                                  fontSize: 39 / 2,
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
                      'Upload a fish image to classify its fish type using computer vision inference over aquaculture species classes.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _UploadCard(
                      pickedImage: _pickedImage,
                      onPickImage: _pickImage,
                      onRemoveImage: _removeImage,
                      onPredict: _predictFishType,
                      isPredicting: _isPredicting,
                    ),
                    if (_result != null) ...[
                      const SizedBox(height: 20),
                      _PredictionResultCard(result: _result!),
                      if (_result!['llmEnhancement'] != null &&
                          _result!['llmEnhancement']!.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _LlmCard(text: _result!['llmEnhancement']!),
                      ],
                    ],
                    PredictionHistoryPanel(
                      title: 'Fish type prediction history',
                      accentColor: _kPrimary,
                      borderColor: _kBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(fishTypeDetectionServiceProvider)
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

class _UploadCard extends StatelessWidget {
  final XFile? pickedImage;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;
  final VoidCallback onPredict;
  final bool isPredicting;

  const _UploadCard({
    required this.pickedImage,
    required this.onPickImage,
    required this.onRemoveImage,
    required this.onPredict,
    required this.isPredicting,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = pickedImage != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF072D3C), Color(0xFF061C2E)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kFieldBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.14),
            blurRadius: 24,
            spreadRadius: -4,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 8, 2, 8),
            child: Text(
              'FISH IMAGE UPLOAD',
              style: GoogleFonts.dmSans(
                color: _kPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
          ),
          if (hasImage)
            _ImagePreview(
              imagePath: pickedImage!.path,
              fileName: pickedImage!.name,
              onRemove: onRemoveImage,
              onChangeImage: onPickImage,
            )
          else
            _UploadDropZone(onTap: onPickImage),
          const SizedBox(height: 14),
          _PredictButton(
            enabled: hasImage && !isPredicting,
            isLoading: isPredicting,
            onTap: onPredict,
          ),
          const SizedBox(height: 6),
        ],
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

class _PredictButton extends StatelessWidget {
  final bool enabled;
  final bool isLoading;
  final VoidCallback onTap;

  const _PredictButton({
    required this.enabled,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final opacity = enabled ? 1.0 : 0.5;

    return Opacity(
      opacity: opacity,
      child: IgnorePointer(
        ignoring: !enabled,
        child: GestureDetector(
          onTap: () {
            Helpers.dismissKeyboard();
            onTap();
          },
          child: Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFF3A9DA5), Color(0xFF72D1D4)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                else
                  const FaIcon(
                    FontAwesomeIcons.fishFins,
                    size: 14,
                    color: Colors.white,
                  ),
                const SizedBox(width: 10),
                Text(
                  isLoading ? 'Predicting...' : 'Predict Fish Type',
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PredictionResultCard extends StatelessWidget {
  final Map<String, String> result;

  const _PredictionResultCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final confidence = double.tryParse(result['confidence'] ?? '0') ?? 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF072D3C), Color(0xFF061C2E)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kFieldBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.13),
            blurRadius: 22,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Container(
          //   width: 44,
          //   height: 4,
          //   decoration: BoxDecoration(
          //     color: _kPrimary,
          //     borderRadius: BorderRadius.circular(99),
          //   ),
          // ),
          // const SizedBox(height: 18),
          Text(
            'PREDICTION RESULT',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: _kPrimary.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(color: _kPrimary.withValues(alpha: 0.35)),
            ),
            child: const Center(
              child: FaIcon(
                FontAwesomeIcons.fishFins,
                size: 28,
                color: _kPrimary,
              ),
            ),
            // child: const Icon(
            //   Icons.set_meal_rounded,
            //   color: _kPrimary,
            //   size: 28,
            // ),
          ),
          const SizedBox(height: 14),
          Text(
            result['label'] ?? '',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 43 / 2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'Model Confidence',
                style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
              ),
              const Spacer(),
              Text(
                '${Helpers.formatDouble(confidence, fractionDigits: 1)}%',
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 24 / 2,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: confidence / 100,
              minHeight: 8,
              backgroundColor: _kBorder,
              valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _LlmCard extends StatelessWidget {
  final String text;
  const _LlmCard({required this.text});

  TextDirection _textDirectionOf(String str) {
    return RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]').hasMatch(str)
        ? TextDirection.rtl
        : TextDirection.ltr;
  }

  @override
  Widget build(BuildContext context) {
    final direction = _textDirectionOf(text);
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
                color: _kPrimary,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'AI INSIGHTS',
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Directionality(
            textDirection: direction,
            child: SimpleMarkdownText(
              text,
              baseStyle: GoogleFonts.dmSans(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 13,
                height: 1.6,
              ),
              textDirection: direction,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}

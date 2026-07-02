/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'package:agromind/dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';
import '../widgets/fruit_ripeness_detection/fruit_ripeness_detection_widgets.dart';

const _kBg = Color(0xFF061510);
const _kPrimary = Color(0xFF5CCB43);
const _kSubtle = Color(0xFF7FA087);
const _kFieldBorder = Color(0xFF2D6B3E);

class FruitRipenessDetectionScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;

  const FruitRipenessDetectionScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<FruitRipenessDetectionScreen> createState() =>
      _FruitRipenessDetectionScreenState();
}

class _FruitRipenessDetectionScreenState
    extends ConsumerState<FruitRipenessDetectionScreen> {
  final ImagePicker _picker = ImagePicker();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _resultKey = GlobalKey();

  XFile? _pickedImage;
  bool _isDetecting = false;
  Map<String, String>? _result;
  int _historyToken = 0;

  void _scrollToOutput() => Helpers.scrollToOutput(
    _scrollController,
    targetContext: _resultKey.currentContext,
    toStart: true,
  );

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

  Future<void> _detectRipeness() async {
    if (_pickedImage == null || _isDetecting) return;

    setState(() => _isDetecting = true);

    try {
      final res = await ref
          .read(fruitRipenessPredictionServiceProvider)
          .predict(_pickedImage!.path);

      String status = 'Ripe';
      String confidence = '80';
      String description =
          res.llmEnhancement ?? 'Evaluation completed successfully.';

      final rawData = res.result;
      if (rawData is Map) {
        final data = rawData['data'] ?? rawData;
        if (data is Map) {
          status =
              (data['predicted_ripeness'] ??
                      data['predictedRipeness'] ??
                      status)
                  .toString();
          final confVal = data['confidence'];
          if (confVal != null) {
            final double val = double.tryParse(confVal.toString()) ?? 0.8;
            confidence =
                (val <= 1.0 && val >= 0)
                    ? (val * 100).toInt().toString()
                    : val.toInt().toString();
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _isDetecting = false;
        _historyToken++;
        _result = {
          'status': status,
          'description': description,
          'confidence': confidence,
        };
      });
      _scrollToOutput();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isDetecting = false;
        Helpers.showError(context, e.toString());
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
            DashboardTopBar(onMenuTap: widget.onMenuTap),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _kPrimary.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.objectGroup,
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
                                text: 'Fruits Ripeness ',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontSize: 20.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: 'Detection',
                                style: GoogleFonts.dmSans(
                                  color: _kPrimary,
                                  fontSize: 20.5,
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
                      'Upload a fruit image to evaluate ripeness state and estimate whether the fruit is unripe, ripe, or rotten.',
                      style: GoogleFonts.dmSans(
                        color: _kSubtle,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 16),
                    UploadCard(
                      pickedImage: _pickedImage,
                      isDetecting: _isDetecting,
                      onPickImage: _pickImage,
                      onRemoveImage: _removeImage,
                      onDetect: _detectRipeness,
                    ),
                    if (_result != null) ...[
                      Padding(
                        key: _resultKey,
                        padding: const EdgeInsets.only(top: 24),
                        child: RipenessResultCard(result: _result!),
                      ),
                    ],
                    PredictionHistoryPanel(
                      title: 'Fruit ripeness history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(fruitRipenessPredictionServiceProvider)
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

/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:agromind/dependency_injection.dart';
import '../../../../core/network/paginated_history.dart';
import '../../../shared/presentation/widgets/prediction_history_panel.dart';
import '../viewmodels/crop_yield_view_model.dart';
import '../widgets/crop_yield_prediction/header_section.dart';
import '../widgets/crop_yield_prediction/input_card.dart';
import '../widgets/crop_yield_prediction/result_section.dart';
import '../../../shared/widgets/dashboard_top_bar.dart';

// ────────────────────────────────────────────────────────────────
// Design constants
// ────────────────────────────────────────────────────────────────
const _kBg = Color(0xFF0A1F10);
const _kPrimary = Color(0xFF4CAF50);
const _kFieldBorder = Color(0xFF2D6B3E);

class CropYieldPredictionScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTap;
  const CropYieldPredictionScreen({super.key, required this.onMenuTap});

  @override
  ConsumerState<CropYieldPredictionScreen> createState() =>
      _CropYieldPredictionScreenState();
}

class _CropYieldPredictionScreenState
    extends ConsumerState<CropYieldPredictionScreen> {
  final ScrollController _scrollController = ScrollController();
  int _historyToken = 0;
  final GlobalKey _resultKey = GlobalKey();

  void _scrollToOutput() => Helpers.scrollToOutput(
    _scrollController,
    targetContext: _resultKey.currentContext,
    toStart: true,
  );

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _predictYield(CropYieldViewModel viewModel) async {
    final didPredict = await viewModel.predictYield();
    if (!mounted || !didPredict) return;
    setState(() {
      _historyToken++;
    });
    _scrollToOutput();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(cropYieldViewModelProvider);

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          children: [
            DashboardTopBar(onMenuTap: widget.onMenuTap),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeaderSection(),
                    const SizedBox(height: 22),
                    InputCard(
                      viewModel: viewModel,
                      onPredict: () => _predictYield(viewModel),
                    ),
                    ResultSection(key: _resultKey, result: viewModel.result),
                    PredictionHistoryPanel(
                      title: 'Crop yield prediction history',
                      accentColor: _kPrimary,
                      borderColor: _kFieldBorder,
                      refreshToken: _historyToken,
                      loadPage: (page, pageSize) async {
                        final history = await ref
                            .read(cropYieldPredictionServiceProvider)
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

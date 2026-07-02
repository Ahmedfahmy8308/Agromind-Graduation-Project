/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../data/services/crop_service.dart';
import 'prediction_result_card.dart';

class ResultSection extends StatelessWidget {
  final CropPredictionResult? result;

  const ResultSection({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    if (result == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: PredictionResultCard(result: result!.toCardMap()),
    );
  }
}

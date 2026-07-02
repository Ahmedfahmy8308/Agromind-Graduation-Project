/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class FishStockEliminationHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? imageUrl;
  final String? inputJson;
  final DateTime createdAt;

  FishStockEliminationHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.imageUrl,
    this.inputJson,
    required this.createdAt,
  });

  factory FishStockEliminationHistoryDto.fromJson(Map<String, dynamic> json) {
    return FishStockEliminationHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class FishStockEliminationPredictResponse {
  final dynamic result;
  final String? llmEnhancement;
  final String? imageUrl;

  FishStockEliminationPredictResponse({
    this.result,
    this.llmEnhancement,
    this.imageUrl,
  });

  factory FishStockEliminationPredictResponse.fromJson(Map<String, dynamic> json) {
    return FishStockEliminationPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
    );
  }
}

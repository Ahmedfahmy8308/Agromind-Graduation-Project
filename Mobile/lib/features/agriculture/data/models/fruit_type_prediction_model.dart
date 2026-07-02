/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class FruitTypePredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? imageUrl;
  final String? inputJson;
  final DateTime createdAt;

  FruitTypePredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.imageUrl,
    this.inputJson,
    required this.createdAt,
  });

  factory FruitTypePredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return FruitTypePredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class FruitTypePredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;
  final String? imageUrl;

  FruitTypePredictionPredictResponse({
    this.result,
    this.llmEnhancement,
    this.imageUrl,
  });

  factory FruitTypePredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return FruitTypePredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
    );
  }
}

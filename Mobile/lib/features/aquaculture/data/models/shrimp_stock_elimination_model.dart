/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class ShrimpStockEliminationHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? imageUrl;
  final String? inputJson;
  final DateTime createdAt;

  ShrimpStockEliminationHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.imageUrl,
    this.inputJson,
    required this.createdAt,
  });

  factory ShrimpStockEliminationHistoryDto.fromJson(Map<String, dynamic> json) {
    return ShrimpStockEliminationHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class ShrimpStockEliminationPredictResponse {
  final dynamic result;
  final String? llmEnhancement;
  final String? imageUrl;

  ShrimpStockEliminationPredictResponse({
    this.result,
    this.llmEnhancement,
    this.imageUrl,
  });

  factory ShrimpStockEliminationPredictResponse.fromJson(Map<String, dynamic> json) {
    return ShrimpStockEliminationPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
    );
  }
}

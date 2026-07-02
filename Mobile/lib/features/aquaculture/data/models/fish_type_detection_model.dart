/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class FishTypeDetectionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? imageUrl;
  final String? inputJson;
  final DateTime createdAt;

  FishTypeDetectionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.imageUrl,
    this.inputJson,
    required this.createdAt,
  });

  factory FishTypeDetectionHistoryDto.fromJson(Map<String, dynamic> json) {
    return FishTypeDetectionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class FishTypeDetectionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;
  final String? imageUrl;

  FishTypeDetectionPredictResponse({
    this.result,
    this.llmEnhancement,
    this.imageUrl,
  });

  factory FishTypeDetectionPredictResponse.fromJson(Map<String, dynamic> json) {
    return FishTypeDetectionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
      imageUrl: json['imageUrl'],
    );
  }
}

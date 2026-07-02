/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class ShortTermWeatherPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String inputJson;
  final DateTime createdAt;

  ShortTermWeatherPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    required this.inputJson,
    required this.createdAt,
  });

  factory ShortTermWeatherPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return ShortTermWeatherPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class ShortTermWeatherPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  ShortTermWeatherPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory ShortTermWeatherPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return ShortTermWeatherPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

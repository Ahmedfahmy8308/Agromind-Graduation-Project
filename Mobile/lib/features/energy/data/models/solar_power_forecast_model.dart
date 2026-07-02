/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class SolarPowerForecastHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String inputJson;
  final DateTime createdAt;

  SolarPowerForecastHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    required this.inputJson,
    required this.createdAt,
  });

  factory SolarPowerForecastHistoryDto.fromJson(Map<String, dynamic> json) {
    return SolarPowerForecastHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class SolarPowerForecastPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  SolarPowerForecastPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory SolarPowerForecastPredictResponse.fromJson(Map<String, dynamic> json) {
    return SolarPowerForecastPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

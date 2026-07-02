/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class WaterQualityPredictionRequest {
  final double ph;
  final double temperature;
  final double turbidity;
  final double dissolvedOxygen;
  final double nh3;
  final double no2;
  final double no3;

  WaterQualityPredictionRequest({
    required this.ph,
    required this.temperature,
    required this.turbidity,
    required this.dissolvedOxygen,
    required this.nh3,
    required this.no2,
    required this.no3,
  });

  Map<String, dynamic> toJson() => {
        'ph': ph,
        'temperature': temperature,
        'turbidity': turbidity,
        'do': dissolvedOxygen,
        'nh3': nh3,
        'no2': no2,
        'no3': no3,
      };
}

class WaterQualityPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  WaterQualityPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory WaterQualityPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return WaterQualityPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class WaterQualityPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  WaterQualityPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory WaterQualityPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return WaterQualityPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

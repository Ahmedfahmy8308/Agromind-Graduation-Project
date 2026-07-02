/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class CropRecommendationRequest {
  final double N;
  final double P;
  final double K;
  final double temperature;
  final double humidity;
  final double ph;
  final double rainfall;

  CropRecommendationRequest({
    required this.N,
    required this.P,
    required this.K,
    required this.temperature,
    required this.humidity,
    required this.ph,
    required this.rainfall,
  });

  Map<String, dynamic> toJson() => {
        'N': N,
        'P': P,
        'K': K,
        'temperature': temperature,
        'humidity': humidity,
        'ph': ph,
        'rainfall': rainfall,
      };
}

class CropRecommendationHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  CropRecommendationHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory CropRecommendationHistoryDto.fromJson(Map<String, dynamic> json) {
    return CropRecommendationHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class CropRecommendationPredictResponse {
  final dynamic result;
  final String? llmEnhancement;
  final double? confidence;

  CropRecommendationPredictResponse({
    this.result,
    this.llmEnhancement,
    this.confidence,
  });

  factory CropRecommendationPredictResponse.fromJson(Map<String, dynamic> json) {
    // Extract confidence from the nested result object if not at top level
    double? conf = (json['confidence'] as num?)?.toDouble();
    if (conf == null && json['result'] is Map) {
      conf = (json['result']['confidence'] as num?)?.toDouble();
    }
    return CropRecommendationPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
      confidence: conf,
    );
  }
}

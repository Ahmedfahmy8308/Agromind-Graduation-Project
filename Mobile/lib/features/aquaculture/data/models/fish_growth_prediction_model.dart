/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class FishGrowthPredictionRequest {
  final double weight;
  final double length;
  final double temperature;
  final double dissolvedOxygen;
  final double ph;
  final double ammonia;
  final double nitrate;
  final double feedProvided;

  FishGrowthPredictionRequest({
    required this.weight,
    required this.length,
    required this.temperature,
    required this.dissolvedOxygen,
    required this.ph,
    required this.ammonia,
    required this.nitrate,
    required this.feedProvided,
  });

  Map<String, dynamic> toJson() => {
        'weight': weight,
        'length': length,
        'temperature': temperature,
        'do': dissolvedOxygen,
        'ph': ph,
        'ammonia': ammonia,
        'nitrate': nitrate,
        'feedProvided': feedProvided,
      };
}

class FishGrowthPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  FishGrowthPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory FishGrowthPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return FishGrowthPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class FishGrowthPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  FishGrowthPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory FishGrowthPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return FishGrowthPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class FertilizerOptimizationRequest {
  final double temperature;
  final double humidity;
  final double moisture;
  final double soilType;
  final double cropType;
  final double nitrogen;
  final double potassium;
  final double phosphorous;
  final double soilPh;
  final double organicCarbon;
  final double cropGrowthStage;

  FertilizerOptimizationRequest({
    required this.temperature,
    required this.humidity,
    required this.moisture,
    required this.soilType,
    required this.cropType,
    required this.nitrogen,
    required this.potassium,
    required this.phosphorous,
    required this.soilPh,
    required this.organicCarbon,
    required this.cropGrowthStage,
  });

  Map<String, dynamic> toJson() => {
        'temperature': temperature,
        'humidity': humidity,
        'moisture': moisture,
        'soilType': soilType,
        'cropType': cropType,
        'nitrogen': nitrogen,
        'potassium': potassium,
        'phosphorous': phosphorous,
        'soilPh': soilPh,
        'organicCarbon': organicCarbon,
        'cropGrowthStage': cropGrowthStage,
      };
}

class FertilizerOptimizationHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  FertilizerOptimizationHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory FertilizerOptimizationHistoryDto.fromJson(Map<String, dynamic> json) {
    return FertilizerOptimizationHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class FertilizerOptimizationPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  FertilizerOptimizationPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory FertilizerOptimizationPredictResponse.fromJson(Map<String, dynamic> json) {
    return FertilizerOptimizationPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

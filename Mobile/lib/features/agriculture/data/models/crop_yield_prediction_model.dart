/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class CropYieldPredictionRequest {
  final String stateName;
  final String cropName;
  final String season;
  final double temperature;
  final double humidity;
  final double soilMoisture;
  final double area;

  CropYieldPredictionRequest({
    required this.stateName,
    required this.cropName,
    required this.season,
    required this.temperature,
    required this.humidity,
    required this.soilMoisture,
    required this.area,
  });

  Map<String, dynamic> toJson() => {
        'stateName': stateName,
        'cropName': cropName,
        'season': season,
        'temperature': temperature,
        'humidity': humidity,
        'soilMoisture': soilMoisture,
        'area': area,
      };
}

class CropYieldPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  CropYieldPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory CropYieldPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return CropYieldPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class CropYieldPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  CropYieldPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory CropYieldPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return CropYieldPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

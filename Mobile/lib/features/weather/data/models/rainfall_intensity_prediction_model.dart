/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class RainfallIntensityPredictionRequest {
  final int year;
  final int month;
  final int day;
  final double temperature;
  final double relativeHumidity;
  final double specificHumidity;

  RainfallIntensityPredictionRequest({
    required this.year,
    required this.month,
    required this.day,
    required this.temperature,
    required this.relativeHumidity,
    required this.specificHumidity,
  });

  Map<String, dynamic> toJson() => {
        'year': year,
        'month': month,
        'day': day,
        'temperature': temperature,
        'relativeHumidity': relativeHumidity,
        'specificHumidity': specificHumidity,
      };
}

class RainfallIntensityPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  RainfallIntensityPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory RainfallIntensityPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return RainfallIntensityPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class RainfallIntensityPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  RainfallIntensityPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory RainfallIntensityPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return RainfallIntensityPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

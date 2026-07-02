/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class IrrigationManagementRequest {
  final double nitrogen;
  final double phosphorus;
  final double potassium;
  final double temperature;
  final double humidity;
  final double ph;
  final double rainfall;
  final String crop;

  IrrigationManagementRequest({
    required this.nitrogen,
    required this.phosphorus,
    required this.potassium,
    required this.temperature,
    required this.humidity,
    required this.ph,
    required this.rainfall,
    required this.crop,
  });

  Map<String, dynamic> toJson() => {
        'nitrogen': nitrogen,
        'phosphorus': phosphorus,
        'potassium': potassium,
        'temperature': temperature,
        'humidity': humidity,
        'ph': ph,
        'rainfall': rainfall,
        'crop': crop,
      };
}

class IrrigationManagementHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  IrrigationManagementHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory IrrigationManagementHistoryDto.fromJson(Map<String, dynamic> json) {
    return IrrigationManagementHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class IrrigationManagementPredictResponse {
  final dynamic result;
  final String? llmEnhancement;
  final double? confidence;

  IrrigationManagementPredictResponse({
    this.result,
    this.llmEnhancement,
    this.confidence,
  });

  factory IrrigationManagementPredictResponse.fromJson(Map<String, dynamic> json) {
    // Extract confidence from the nested result object if not at top level
    double? conf = (json['confidence'] as num?)?.toDouble();
    if (conf == null && json['result'] is Map) {
      conf = (json['result']['confidence'] as num?)?.toDouble();
    }
    return IrrigationManagementPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
      confidence: conf,
    );
  }
}

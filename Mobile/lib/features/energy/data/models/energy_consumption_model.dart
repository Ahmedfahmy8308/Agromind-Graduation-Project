/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class EnergyConsumptionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String inputJson;
  final DateTime createdAt;

  EnergyConsumptionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    required this.inputJson,
    required this.createdAt,
  });

  factory EnergyConsumptionHistoryDto.fromJson(Map<String, dynamic> json) {
    return EnergyConsumptionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class EnergyConsumptionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  EnergyConsumptionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory EnergyConsumptionPredictResponse.fromJson(Map<String, dynamic> json) {
    return EnergyConsumptionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

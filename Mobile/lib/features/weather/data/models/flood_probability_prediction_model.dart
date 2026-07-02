/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class FloodProbabilityPredictionRequest {
  final double monsoonIntensity;
  final double topographyDrainage;
  final double riverManagement;
  final double deforestation;
  final double urbanization;
  final double climateChange;
  final double damsQuality;
  final double siltation;
  final double agriculturalPractices;
  final double encroachments;
  final double ineffectiveDisasterPreparedness;
  final double drainageSystems;
  final double coastalVulnerability;
  final double landslides;
  final double watersheds;
  final double deterioratingInfrastructure;
  final double populationScore;
  final double wetlandLoss;
  final double inadequatePlanning;
  final double politicalFactors;
  final double aspectRatio;

  FloodProbabilityPredictionRequest({
    required this.monsoonIntensity,
    required this.topographyDrainage,
    required this.riverManagement,
    required this.deforestation,
    required this.urbanization,
    required this.climateChange,
    required this.damsQuality,
    required this.siltation,
    required this.agriculturalPractices,
    required this.encroachments,
    required this.ineffectiveDisasterPreparedness,
    required this.drainageSystems,
    required this.coastalVulnerability,
    required this.landslides,
    required this.watersheds,
    required this.deterioratingInfrastructure,
    required this.populationScore,
    required this.wetlandLoss,
    required this.inadequatePlanning,
    required this.politicalFactors,
    required this.aspectRatio,
  });

  Map<String, dynamic> toJson() => {
        'monsoonIntensity': monsoonIntensity,
        'topographyDrainage': topographyDrainage,
        'riverManagement': riverManagement,
        'deforestation': deforestation,
        'urbanization': urbanization,
        'climateChange': climateChange,
        'damsQuality': damsQuality,
        'siltation': siltation,
        'agriculturalPractices': agriculturalPractices,
        'encroachments': encroachments,
        'ineffectiveDisasterPreparedness': ineffectiveDisasterPreparedness,
        'drainageSystems': drainageSystems,
        'coastalVulnerability': coastalVulnerability,
        'landslides': landslides,
        'watersheds': watersheds,
        'deterioratingInfrastructure': deterioratingInfrastructure,
        'populationScore': populationScore,
        'wetlandLoss': wetlandLoss,
        'inadequatePlanning': inadequatePlanning,
        'politicalFactors': politicalFactors,
        'aspectRatio': aspectRatio,
      };
}

class FloodProbabilityPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  FloodProbabilityPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory FloodProbabilityPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return FloodProbabilityPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class FloodProbabilityPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  FloodProbabilityPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory FloodProbabilityPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return FloodProbabilityPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class DroughtRiskPredictionRequest {
  final double rh2m;
  final double t2mMax;
  final double t2mMin;
  final double t2m;
  final double ws2m;
  final double allskySfcSwDwn;
  final double prectotcorr;
  final double spei;
  final double latitude;
  final double longitude;
  final int month;

  DroughtRiskPredictionRequest({
    required this.rh2m,
    required this.t2mMax,
    required this.t2mMin,
    required this.t2m,
    required this.ws2m,
    required this.allskySfcSwDwn,
    required this.prectotcorr,
    required this.spei,
    required this.latitude,
    required this.longitude,
    required this.month,
  });

  Map<String, dynamic> toJson() => {
        'rh2m': rh2m,
        't2mMax': t2mMax,
        't2mMin': t2mMin,
        't2m': t2m,
        'ws2m': ws2m,
        'allskySfcSwDwn': allskySfcSwDwn,
        'prectotcorr': prectotcorr,
        'spei': spei,
        'latitude': latitude,
        'longitude': longitude,
        'month': month,
      };
}

class DroughtRiskPredictionHistoryDto {
  final int id;
  final String aiResultJson;
  final String? llmEnhancement;
  final String? inputJson;
  final DateTime createdAt;

  DroughtRiskPredictionHistoryDto({
    required this.id,
    required this.aiResultJson,
    this.llmEnhancement,
    this.inputJson,
    required this.createdAt,
  });

  factory DroughtRiskPredictionHistoryDto.fromJson(Map<String, dynamic> json) {
    return DroughtRiskPredictionHistoryDto(
      id: json['id'],
      aiResultJson: json['aiResultJson'] ?? '',
      llmEnhancement: json['llmEnhancement'],
      inputJson: json['requestJson'] ?? json['inputJson'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class DroughtRiskPredictionPredictResponse {
  final dynamic result;
  final String? llmEnhancement;

  DroughtRiskPredictionPredictResponse({
    this.result,
    this.llmEnhancement,
  });

  factory DroughtRiskPredictionPredictResponse.fromJson(Map<String, dynamic> json) {
    return DroughtRiskPredictionPredictResponse(
      result: json['result'],
      llmEnhancement: json['llmEnhancement'],
    );
  }
}

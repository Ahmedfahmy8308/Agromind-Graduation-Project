/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:convert';

String summarizeModelResponse(dynamic raw) {
  var decoded = _decodeMaybeJson(raw);
  if (decoded is Map && decoded.containsKey('data') && decoded['data'] is Map) {
    decoded = decoded['data'];
  }

  if (decoded is Map) {
    final map = Map<String, dynamic>.from(decoded);
    final preferredKeys = <String>[
      'status',
      'prediction',
      'result',
      'label',
      'class',
      'crop',
      'disease',
      'yield',
      'unit',
      'confidence',
      'accuracy',
      'probability',
      'recommendation',
      'description',
      'severity',
      'summary',
      'message',
      'answer',
      'content',
    ];

    final lines = <String>[];
    final usedKeys = <String>{};

    void addEntry(String key, dynamic value) {
      final keyLower = key.toLowerCase();
      if (keyLower.contains('top_') ||
          keyLower.contains('toppred') ||
          keyLower.contains('top pred') ||
          keyLower.contains('detection') ||
          keyLower.contains('bbox') ||
          keyLower.contains('class_') ||
          keyLower == 'success' ||
          keyLower == 'message') {
        return;
      }
      if (value is List || value is Map) {
        return;
      }
      final text = _stringifyJsonValue(value);
      if (text.trim().isEmpty) return;
      usedKeys.add(key);
      lines.add('${_humanizeKey(key)}: $text');
    }

    for (final key in preferredKeys) {
      if (map.containsKey(key)) {
        addEntry(key, map[key]);
      }
    }

    map.forEach((key, value) {
      if (!usedKeys.contains(key)) {
        addEntry(key, value);
      }
    });

    if (lines.isNotEmpty) {
      return lines.take(12).join('\n');
    }
  }

  if (decoded is List) {
    final items =
        decoded
            .take(6)
            .map(_stringifyJsonValue)
            .where((item) => item.trim().isNotEmpty)
            .toList();
    if (items.isNotEmpty) {
      return items.map((item) => '• $item').join('\n');
    }
  }

  final fallback = _stringifyJsonValue(decoded);
  return fallback.trim().isEmpty ? 'No details available.' : fallback;
}

dynamic _decodeMaybeJson(dynamic raw) {
  if (raw is String) {
    final s = raw.trim();
    if (s.isEmpty) return s;
    if ((s.startsWith('{') && s.endsWith('}')) ||
        (s.startsWith('[') && s.endsWith(']'))) {
      try {
        return jsonDecode(s);
      } catch (_) {
        return s;
      }
    }
    return s;
  }
  return raw;
}

String _stringifyJsonValue(dynamic value) {
  final decoded = _decodeMaybeJson(value);

  if (decoded == null) return '';
  if (decoded is Map) {
    final map = Map<String, dynamic>.from(decoded);
    return map.entries
        .where((entry) {
          final kLower = entry.key.toString().toLowerCase();
          return !(kLower.contains('top_') ||
              kLower.contains('toppred') ||
              kLower.contains('top pred') ||
              kLower.contains('detection') ||
              kLower.contains('bbox') ||
              kLower.contains('class_') ||
              kLower == 'success' ||
              kLower == 'message');
        })
        .take(4)
        .map(
          (entry) =>
              '${_humanizeKey('${entry.key}')}: ${_stringifyJsonValue(entry.value)}',
        )
        .where((part) => part.trim().isNotEmpty)
        .join(', ');
  }
  if (decoded is List) {
    return decoded
        .take(4)
        .map(_stringifyJsonValue)
        .where((item) => item.trim().isNotEmpty)
        .join(', ');
  }
  return decoded.toString();
}

String _humanizeKey(String key) {
  final withSpaces = key
      .replaceAllMapped(
        RegExp(r'([a-z0-9])([A-Z])'),
        (match) => '${match.group(1)} ${match.group(2)}',
      )
      .replaceAll('_', ' ');
  return withSpaces
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .map((part) => part[0].toUpperCase() + part.substring(1))
      .join(' ');
}

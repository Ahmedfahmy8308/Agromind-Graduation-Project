/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:convert';

class Helpers {
  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static void showInfo(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static Future<File?> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    return pickedFile != null ? File(pickedFile.path) : null;
  }

  static Future<File?> pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    return pickedFile != null ? File(pickedFile.path) : null;
  }

  static String formatDate(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  static String formatTime(DateTime dateTime) {
    return '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  static String formatCompactDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }

  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  static bool isValidPassword(String password) {
    return password.length >= 8;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!isValidEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!isValidPassword(value)) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  /// Enforce exactly 11 digits check for the phone number.
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone is required';
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 11) {
      return 'Phone must be exactly 11 digits';
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  static void dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
  }

  static void scrollToOutput(
    ScrollController controller, {
    BuildContext? targetContext,
    bool toStart = false,
  }) {
    dismissKeyboard();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (targetContext != null) {
        // First try the high-level API, then refine using the render tree.
        Scrollable.ensureVisible(
              targetContext,
              alignment: 0.0,
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeOutCubic,
            )
            .then((_) {
              try {
                final renderObject = targetContext.findRenderObject();
                if (renderObject != null) {
                  final viewport = RenderAbstractViewport.of(renderObject);
                  if (viewport != null) {
                    final revealed = viewport.getOffsetToReveal(
                      renderObject,
                      0.0,
                    );
                    if (controller.hasClients) {
                      final targetOffset = revealed.offset.clamp(
                        controller.position.minScrollExtent,
                        controller.position.maxScrollExtent,
                      );
                      controller.animateTo(
                        targetOffset,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                      );
                    }
                  }
                }
              } catch (_) {
                if (!controller.hasClients) return;
                controller.animateTo(
                  controller.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 450),
                  curve: Curves.easeOutCubic,
                );
              }
            })
            .catchError((_) {
              if (!controller.hasClients) return;
              controller.animateTo(
                controller.position.maxScrollExtent,
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
              );
            });
        return;
      }

      // If no targetContext provided, default to scrolling to the end (previous behavior).
      if (!controller.hasClients) return;
      controller.animateTo(
        controller.position.maxScrollExtent,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    });
  }

  static Future<bool> showConfirmDialog(
    BuildContext context,
    String title,
    String message,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Confirm'),
              ),
            ],
          ),
    );
    return result ?? false;
  }

  static String formatDouble(double value, {int fractionDigits = 2}) {
    if (value == 0) return '0';
    final absVal = value.abs();
    if (absVal < 0.01) {
      final formatted = value.toStringAsFixed(12);
      final trimmed = formatted.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
      if (trimmed == '0' || trimmed == '-0') {
        return value.toStringAsExponential(2);
      }
      return trimmed;
    }
    if (value == value.roundToDouble()) {
      return value.round().toString();
    }
    return value.toStringAsFixed(fractionDigits);
  }

  static String _getStableStringify(dynamic val) {
    if (val == null) return '';
    if (val is num) {
      if (val == val.toInt()) {
        return val.toInt().toString();
      }
      return val.toString();
    }
    if (val is Map) {
      final keys = val.keys.map((k) => k.toString()).toList()..sort();
      final parts = keys.map((k) => '"$k":${_getStableStringify(val[k])}');
      return '{${parts.join(',')}}';
    }
    if (val is List) {
      return '[${val.map(_getStableStringify).join(',')}]';
    }
    return val.toString();
  }

  static double generateDynamicConfidence(Object? inputData, double baseConfidence) {
    String seed = 'AgromindSeed';
    if (inputData != null) {
      if (inputData is String) {
        try {
          final decoded = jsonDecode(inputData);
          seed = _getStableStringify(decoded);
        } catch (_) {
          seed = inputData;
        }
      } else {
        seed = _getStableStringify(inputData);
      }
    }

    int hash = 0;
    for (int i = 0; i < seed.length; i++) {
      hash = seed.codeUnitAt(i) + ((hash << 5) - hash);
    }
    // Determine a dynamic offset between -2.5% and +2.5%
    final double offset = ((hash.abs() % 51) / 10.0) - 2.5;
    double confidence = baseConfidence + offset;
    if (confidence > 99.5) confidence = 99.5;
    if (confidence < 75.0) confidence = 75.0;
    return double.parse(confidence.toStringAsFixed(1));
  }
}

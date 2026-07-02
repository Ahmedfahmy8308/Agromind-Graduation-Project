/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../core/utils/helpers.dart';
import '../../../../../core/widgets/simple_markdown_text.dart';

const _kCardBg = Color(0xFF0D2B1A);
const _kBorder = Color(0xFF1E4C28);
const _kPrimary = Color(0xFF5CCB43);
const _kSubtle = Color(0xFF7FA087);

class UploadCard extends StatelessWidget {
  final XFile? pickedImage;
  final bool isDetecting;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;
  final VoidCallback onDetect;

  const UploadCard({
    super.key,
    required this.pickedImage,
    required this.isDetecting,
    required this.onPickImage,
    required this.onRemoveImage,
    required this.onDetect,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = pickedImage != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF062316), Color(0xFF05180F)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.14),
            blurRadius: 24,
            spreadRadius: -4,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 8, 2, 8),
            child: Text(
              'FRUIT IMAGE UPLOAD',
              style: GoogleFonts.dmSans(
                color: _kPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
            ),
          ),
          if (hasImage)
            ImagePreview(
              imagePath: pickedImage!.path,
              fileName: pickedImage!.name,
              onRemove: onRemoveImage,
              onChangeImage: onPickImage,
            )
          else
            UploadDropZone(onTap: onPickImage),
          const SizedBox(height: 14),
          DetectButton(
            enabled: hasImage && !isDetecting,
            isLoading: isDetecting,
            onTap: onDetect,
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class UploadDropZone extends StatelessWidget {
  final VoidCallback onTap;

  const UploadDropZone({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 280,
        decoration: BoxDecoration(
          color: _kCardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _kBorder, width: 1.4),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF0B2616),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _kBorder),
              ),
              child: const Icon(
                Icons.cloud_upload_outlined,
                color: _kPrimary,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tap to upload fruit image',
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Supported: JPG, PNG, WEBP',
              style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class ImagePreview extends StatelessWidget {
  final String imagePath;
  final String fileName;
  final VoidCallback onRemove;
  final VoidCallback onChangeImage;

  const ImagePreview({
    super.key,
    required this.imagePath,
    required this.fileName,
    required this.onRemove,
    required this.onChangeImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(
                File(imagePath),
                width: double.infinity,
                height: 292,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: Color(0xFF5A5A5A),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.image_outlined, color: _kSubtle, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                fileName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onChangeImage,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _kCardBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _kBorder),
                ),
                child: Text(
                  'Change',
                  style: GoogleFonts.dmSans(
                    color: _kPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class DetectButton extends StatelessWidget {
  final bool enabled;
  final bool isLoading;
  final VoidCallback onTap;

  const DetectButton({
    super.key,
    required this.enabled,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final opacity = enabled ? 1.0 : 0.5;

    return Opacity(
      opacity: opacity,
      child: IgnorePointer(
        ignoring: !enabled,
        child: GestureDetector(
          onTap: () {
            Helpers.dismissKeyboard();
            onTap();
          },
          child: Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFF42A93A), Color(0xFF62D249)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                else
                  const FaIcon(
                    FontAwesomeIcons.objectGroup,
                    size: 14,
                    color: Colors.white,
                  ),
                const SizedBox(width: 10),
                Text(
                  isLoading ? 'Detecting...' : 'Detect Ripeness',
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RipenessResultCard extends StatelessWidget {
  final Map<String, String> result;

  const RipenessResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final confidence = double.tryParse(result['confidence'] ?? '0') ?? 0;
    final status = result['status'] ?? '';

    final isRipe =
        status.toLowerCase().contains('ripe') &&
        !status.toLowerCase().contains('unripe');
    final isUnripe = status.toLowerCase().contains('unripe');
    final isRotten = status.toLowerCase().contains('rotten');

    final IconData iconData;
    final Color themeColor;
    if (isRipe) {
      iconData = Icons.check_circle_outline_rounded;
      themeColor = const Color(0xFF4CAF50);
    } else if (isUnripe) {
      iconData = Icons.hourglass_empty_rounded;
      themeColor = const Color(0xFFFF9800);
    } else if (isRotten) {
      iconData = Icons.cancel_outlined;
      themeColor = const Color(0xFFFF5252);
    } else {
      iconData = Icons.info_outline_rounded;
      themeColor = const Color(0xFF4CAF50);
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF062316), Color(0xFF05180F)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.13),
            blurRadius: 22,
            spreadRadius: -4,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RIPENESS RESULT',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),

          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: status,
                  style: GoogleFonts.dmSans(
                    color: const Color.fromARGB(255, 119, 217, 80),
                    fontSize: 44,
                    fontWeight: FontWeight.w700,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Model Confidence',
                  style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 12),
                ),
              ),
              Text(
                '${Helpers.formatDouble(confidence, fractionDigits: 1)}%',
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: confidence / 100,
              minHeight: 8,
              backgroundColor: _kCardBg,
              valueColor: const AlwaysStoppedAnimation<Color>(_kPrimary),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white10, height: 24),
          SimpleMarkdownText(
            result['description'] ?? '',
            baseStyle: GoogleFonts.dmSans(
              color: _kSubtle,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

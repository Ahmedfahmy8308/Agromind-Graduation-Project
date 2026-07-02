/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/utils/helpers.dart';
import '../../viewmodels/disease_detection_view_model.dart';

const _kBg = Color(0xFF0A1F10);
const _kCardBg = Color(0xFF0D2B1A);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF7A9A7A);
const _kFieldBorder = Color(0xFF2D6B3E);

class UploadCard extends StatelessWidget {
  final DiseaseDetectionViewModel viewModel;
  final VoidCallback onAnalyze;

  const UploadCard({
    super.key,
    required this.viewModel,
    required this.onAnalyze,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A3D24), Color(0xFF0D2017)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kFieldBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withValues(alpha: 0.08),
            blurRadius: 20,
            spreadRadius: -2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PLANT IMAGE UPLOAD',
            style: GoogleFonts.dmSans(
              color: _kPrimary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          if (viewModel.pickedImage != null)
            ImagePreview(
              imagePath: viewModel.pickedImage!.path,
              fileName: viewModel.pickedImage!.name,
              onRemove: viewModel.removeImage,
              onChangeImage: viewModel.pickImage,
            )
          else
            UploadDropZone(onTap: viewModel.pickImage),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed:
                  (viewModel.pickedImage == null || viewModel.loading)
                      ? null
                      : () {
                        Helpers.dismissKeyboard();
                        onAnalyze();
                      },
              icon:
                  viewModel.loading
                      ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                      : const FaIcon(FontAwesomeIcons.searchengin, size: 16),
              label: Text(
                viewModel.loading ? 'Analyzing…' : 'Analyze Plant',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _kPrimary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: _kPrimary.withValues(alpha: 0.35),
                disabledForegroundColor: Colors.white.withValues(alpha: 0.5),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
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
          border: Border.all(color: _kFieldBorder, width: 1.4),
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
                border: Border.all(color: _kFieldBorder),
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
                height: 240,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 18,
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
                style: GoogleFonts.dmSans(color: _kSubtle, fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: onChangeImage,
              child: Text(
                'Change',
                style: GoogleFonts.dmSans(
                  color: _kPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

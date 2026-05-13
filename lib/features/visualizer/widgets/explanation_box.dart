import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ExplanationBox extends StatelessWidget {
  final String stepExplanation;
  final bool isRunning;

  const ExplanationBox({
    super.key,
    required this.stepExplanation,
    required this.isRunning,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.deepPurple.shade800, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: AppColors.accent, size: 18.0),
              const SizedBox(width: 8.0),
              Text(
                'Langkah Kerja Algoritma ${isRunning ? "Aktif" : ""}:',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                  fontSize: 12.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6.0),
          Text(
            stepExplanation,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.0,
              height: 1.4,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

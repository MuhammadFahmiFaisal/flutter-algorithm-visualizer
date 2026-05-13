import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AlgorithmSelector extends StatelessWidget {
  final String algorithmName;
  final bool isSelected;
  final bool isEnabled;
  final VoidCallback onTap;

  const AlgorithmSelector({
    super.key,
    required this.algorithmName,
    required this.isSelected,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(colors: AppColors.activeGradient)
              : null,
          color: isSelected ? null : AppColors.cardBg,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? AppColors.accent : Colors.deepPurple.shade900,
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            algorithmName,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.white60,
              fontSize: 14.0,
            ),
          ),
        ),
      ),
    );
  }
}

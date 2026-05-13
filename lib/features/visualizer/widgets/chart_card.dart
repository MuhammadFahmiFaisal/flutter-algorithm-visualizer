import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/visualizer_controller.dart';
import 'visual_bar.dart';

class ChartCard extends StatelessWidget {
  final VisualizerController controller;
  final int tabIndex; // 0 for Sorting, 1 for Searching

  const ChartCard({
    super.key,
    required this.controller,
    required this.tabIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(10, (index) {
            final value = controller.numbers[index];
            Color barColor = AppColors.defaultBar;
            bool isHighlighted = false;
            double opacity = 1.0;

            final isRunning = controller.isRunning;
            final foundIndex = controller.foundIndex;
            final activeIndex1 = controller.activeIndex1;
            final activeIndex2 = controller.activeIndex2;
            final binaryLow = controller.binaryLow;
            final binaryHigh = controller.binaryHigh;
            final binaryMid = controller.binaryMid;
            final searchingAlgorithm = controller.searchingAlgorithm;
            final isSorted = controller.isSorted;

            // Highlight colors based on current animation state
            if (isRunning || foundIndex != -1 || activeIndex1 != -1 || binaryLow != -1) {
              if (index == foundIndex) {
                barColor = AppColors.highlightFound; // Green
                isHighlighted = true;
              } else if (tabIndex == 0) {
                // --- Sorting Tab ---
                if (index == activeIndex1 || index == activeIndex2) {
                  barColor = AppColors.highlightCompare; // Amber
                  isHighlighted = true;
                }
              } else {
                // --- Searching Tab ---
                if (searchingAlgorithm == 'Linear') {
                  if (index == activeIndex1) {
                    barColor = AppColors.highlightLinear; // Cyan
                    isHighlighted = true;
                  }
                } else {
                  // Binary Search
                  if (index == binaryMid) {
                    barColor = AppColors.highlightCompare; // Amber (Mid)
                    isHighlighted = true;
                  } else if (index == binaryLow) {
                    barColor = AppColors.highlightLow; // Blue (Low)
                  } else if (index == binaryHigh) {
                    barColor = AppColors.highlightHigh; // Red (High)
                  } else if (binaryLow != -1 && binaryHigh != -1 && (index < binaryLow || index > binaryHigh)) {
                    opacity = 0.15; // Dim discarded section of binary search bounds
                  }
                }
              }
            } else {
              // Sorting complete
              if (isSorted) {
                barColor = AppColors.sortedBar;
              }
            }

            return Expanded(
              child: VisualBar(
                index: index,
                value: value,
                maxHeight: 80.0,
                speedMs: controller.speedMs,
                barColor: barColor,
                isHighlighted: isHighlighted,
                opacity: opacity,
              ),
            );
          }),
        ),
      ),
    );
  }
}

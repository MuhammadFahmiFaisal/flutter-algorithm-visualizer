import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class VisualBar extends StatelessWidget {
  final int index;
  final int value;
  final double maxHeight;
  final int speedMs;
  final Color barColor;
  final bool isHighlighted;
  final double opacity;

  const VisualBar({
    super.key,
    required this.index,
    required this.value,
    required this.maxHeight,
    required this.speedMs,
    required this.barColor,
    required this.isHighlighted,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    // Restrict visualization bounds to prevent overflow (clamp value between 1 and 99)
    final double normalizedHeight = (value.clamp(1, 99) / 100.0) * maxHeight;

    return Opacity(
      opacity: opacity,
      child: AnimatedContainer(
        duration: Duration(milliseconds: (speedMs * 0.4).round()),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.symmetric(horizontal: 2.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Number above the bar
            Text(
              '$value',
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.bold,
                color: isHighlighted ? AppColors.accent : Colors.white,
              ),
            ),
            const SizedBox(height: 6.0),
            
            // Physical Bar Graphic
            Container(
              height: normalizedHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [barColor.withValues(alpha: 0.6), barColor],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6.0),
                  topRight: Radius.circular(6.0),
                ),
                border: isHighlighted
                    ? Border.all(color: Colors.white, width: 1.5)
                    : null,
                boxShadow: isHighlighted
                    ? [
                        BoxShadow(
                          color: barColor.withValues(alpha: 0.8),
                          blurRadius: 8.0,
                          spreadRadius: 1.0,
                        )
                      ]
                    : [],
              ),
            ),
            const SizedBox(height: 6.0),
            
            // Array Index text below: [0] to [9]
            Text(
              '[$index]',
              style: TextStyle(
                fontSize: 10.0,
                color: isHighlighted ? AppColors.accent : Colors.white54,
                fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

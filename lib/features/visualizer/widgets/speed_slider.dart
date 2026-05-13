import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/visualizer_controller.dart';

class SpeedSlider extends StatelessWidget {
  final VisualizerController controller;

  const SpeedSlider({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final speedMs = controller.speedMs;
    final isRunning = controller.isRunning;

    return Card(
      color: AppColors.cardBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: Row(
          children: [
            const Icon(Icons.speed, color: AppColors.accent),
            const SizedBox(width: 10.0),
            const Text(
              'Kecepatan:',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.white70,
                fontSize: 13.0,
              ),
            ),
            Expanded(
              child: Slider(
                value: (2200 - speedMs).toDouble(), // Delay inverted so sliding right is faster
                min: 200.0,
                max: 2000.0,
                divisions: 18,
                activeColor: Colors.deepPurple.shade400,
                inactiveColor: Colors.deepPurple.shade900,
                onChanged: isRunning
                    ? null
                    : (value) {
                        controller.updateSpeed((2200 - value).toInt());
                      },
              ),
            ),
            Text(
              '${(2200 - speedMs) / 1000}s',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12.0,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

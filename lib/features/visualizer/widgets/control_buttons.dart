import 'package:flutter/material.dart';
import '../controllers/visualizer_controller.dart';

class SortingControlRow extends StatelessWidget {
  final VisualizerController controller;

  const SortingControlRow({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isRunning = controller.isRunning;
    final sortingAlgorithm = controller.sortingAlgorithm;

    return Row(
      children: [
        // PLAY Button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: isRunning
                ? null
                : () {
                    if (sortingAlgorithm == 'Bubble') {
                      controller.runBubbleSort();
                    } else {
                      controller.runSelectionSort();
                    }
                  },
            icon: const Icon(Icons.play_arrow),
            label: const Text('Mulai Urutkan', style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
            ),
          ),
        ),
        const SizedBox(width: 8.0),
        
        // STOP Button
        ElevatedButton(
          onPressed: !isRunning
              ? null
              : () => controller.stopExecution('Pengurutan dihentikan secara paksa.'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade700,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          ),
          child: const Icon(Icons.stop),
        ),
        const SizedBox(width: 8.0),

        // REVERT / RESET Button
        ElevatedButton(
          onPressed: isRunning ? null : controller.revertToInitialInputs,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueGrey.shade800,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          ),
          child: const Icon(Icons.refresh),
        ),
      ],
    );
  }
}

class SearchingControlRow extends StatelessWidget {
  final VisualizerController controller;

  const SearchingControlRow({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isRunning = controller.isRunning;
    final searchingAlgorithm = controller.searchingAlgorithm;

    return Row(
      children: [
        // PLAY SEARCH Button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: isRunning
                ? null
                : () {
                    final target = int.tryParse(controller.searchController.text) ?? -1;
                    if (target == -1) {
                      controller.stopExecution('Harap isi angka target pencarian yang valid!');
                      return;
                    }
                    if (searchingAlgorithm == 'Linear') {
                      controller.runLinearSearch(target);
                    } else {
                      controller.runBinarySearch(target);
                    }
                  },
            icon: const Icon(Icons.search),
            label: const Text('Mulai Cari', style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo.shade600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
            ),
          ),
        ),
        const SizedBox(width: 8.0),
        
        // STOP Button
        ElevatedButton(
          onPressed: !isRunning
              ? null
              : () => controller.stopExecution('Pencarian dihentikan.'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade700,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          ),
          child: const Icon(Icons.stop),
        ),
        const SizedBox(width: 8.0),

        // RESET HIGHLIGHTS Button
        ElevatedButton(
          onPressed: isRunning
              ? null
              : () {
                  controller.clearHighlights();
                  controller.stopExecution('Pencarian di-reset. Siap mencari kembali.');
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueGrey.shade800,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          ),
          child: const Icon(Icons.refresh),
        ),
      ],
    );
  }
}

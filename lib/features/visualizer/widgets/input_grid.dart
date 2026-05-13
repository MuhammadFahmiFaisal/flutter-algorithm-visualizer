import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/visualizer_controller.dart';

class InputGrid extends StatelessWidget {
  final VisualizerController controller;

  const InputGrid({
    super.key,
    required this.controller,
  });

  void _onSavePressed(BuildContext context) {
    final success = controller.saveAndProcessNumbers();
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ 10 Angka sukses disimpan! Kunci visualisasi telah terbuka.'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Harap masukkan ke-10 angka terlebih dahulu sebelum memproses!'),
          backgroundColor: AppColors.warning,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaved = controller.isInputSaved;
    final isRunning = controller.isRunning;

    return Card(
      color: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8.0,
              runSpacing: 4.0,
              children: [
                const Text(
                  'Input 10 Angka (Max 99)',
                  style: TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton.icon(
                      onPressed: (isSaved || isRunning) ? null : controller.generateRandomNumbers,
                      icon: const Icon(Icons.shuffle, size: 16.0),
                      label: const Text('Acak Angka'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.accent,
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: (isSaved || isRunning) ? null : controller.resetInputs,
                      icon: const Icon(Icons.refresh, size: 16.0),
                      label: const Text('Reset'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.error,
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 10.0),
            
            // Grid Input 10 Angka (Responsive 5x2)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                childAspectRatio: 1.3,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.inputBg,
                    borderRadius: BorderRadius.circular(10.0),
                    border: Border.all(
                      color: (isSaved || isRunning)
                          ? Colors.grey.shade800 
                          : Colors.deepPurple.shade900,
                      width: 1.5,
                    ),
                  ),
                  child: TextField(
                    controller: controller.controllers[index],
                    focusNode: controller.focusNodes[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    enabled: !isSaved && !isRunning,
                    textInputAction: index < 9 ? TextInputAction.next : TextInputAction.done,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                      color: Colors.white,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(2),
                    ],
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16.0),
            
            // Tombol Kunci / Simpan Angka (Memenuhi instruksi soal)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isRunning
                    ? null
                    : (isSaved
                        ? controller.unlockNumbers
                        : () => _onSavePressed(context)),
                icon: Icon(isSaved ? Icons.lock_open : Icons.lock, size: 18.0),
                label: Text(
                  isSaved
                      ? 'Ubah Angka (Buka Kunci)'
                      : 'Simpan & Proses 10 Angka',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.0),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSaved
                      ? Colors.blueGrey.shade700
                      : Colors.deepPurple.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

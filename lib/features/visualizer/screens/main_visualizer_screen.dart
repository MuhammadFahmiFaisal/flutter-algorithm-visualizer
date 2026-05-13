import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/visualizer_controller.dart';
import '../widgets/student_header.dart';
import '../widgets/input_grid.dart';
import '../widgets/speed_slider.dart';
import '../widgets/explanation_box.dart';
import '../widgets/algorithm_selector.dart';
import '../widgets/chart_card.dart';
import '../widgets/control_buttons.dart';

class MainVisualizerScreen extends StatefulWidget {
  const MainVisualizerScreen({super.key});

  @override
  State<MainVisualizerScreen> createState() => _MainVisualizerScreenState();
}

class _MainVisualizerScreenState extends State<MainVisualizerScreen>
    with SingleTickerProviderStateMixin {
  late final VisualizerController _controller;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _controller = VisualizerController();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _controller.onTabChanged(_tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.school, color: AppColors.accent),
            SizedBox(width: 10.0),
            Text(
              'UTS Pemrograman Mobile',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
            ),
          ],
        ),
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- HEADER INFO MAHASISWA ---
                const StudentHeader(),
                const SizedBox(height: 16.0),

                // --- PANEL INPUT 10 ANGKA ---
                InputGrid(controller: _controller),
                const SizedBox(height: 16.0),

                if (!_controller.isInputSaved) ...[
                  Card(
                    color: AppColors.cardBg,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.lock_outline_rounded,
                            size: 64.0,
                            color: AppColors.accent,
                          ),
                          const SizedBox(height: 16.0),
                          const Text(
                            'Pilihan Algoritma Terkunci',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          const Text(
                            'Silakan isi ke-10 kotak input di atas (manual atau klik "Acak Angka"), lalu klik "Simpan & Proses 10 Angka" untuk membuka menu Sorting & Searching.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.0,
                              color: Colors.white70,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  // --- TAB BAR UTAMA ---
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardBg,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicatorColor: AppColors.accent,
                      labelColor: AppColors.accent,
                      unselectedLabelColor: Colors.white70,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabs: const [
                        Tab(icon: Icon(Icons.bar_chart), text: '📊 Pengurutan (Sorting)'),
                        Tab(icon: Icon(Icons.search), text: '🔍 Pencarian (Searching)'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16.0),

                  // --- TAB VIEWS CONTENT ---
                  SizedBox(
                    height: 580.0,
                    child: TabBarView(
                      controller: _tabController,
                      physics: const NeverScrollableScrollPhysics(), // Disable swipe gesture
                      children: [
                        _buildSortingTab(),
                        _buildSearchingTab(),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  // ==================== WIDGET TAB SORTING ====================
  Widget _buildSortingTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Pemilih Algoritma Sorting (Toggle)
        Row(
          children: [
            Expanded(
              child: AlgorithmSelector(
                algorithmName: 'Bubble Sort',
                isSelected: _controller.sortingAlgorithm == 'Bubble',
                isEnabled: !_controller.isRunning,
                onTap: () => _controller.updateSortingAlgorithm('Bubble'),
              ),
            ),
            const SizedBox(width: 10.0),
            Expanded(
              child: AlgorithmSelector(
                algorithmName: 'Selection Sort',
                isSelected: _controller.sortingAlgorithm == 'Selection',
                isEnabled: !_controller.isRunning,
                onTap: () => _controller.updateSortingAlgorithm('Selection'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16.0),

        // Pengatur Kecepatan
        SpeedSlider(controller: _controller),
        const SizedBox(height: 16.0),

        // Visualisasi Chart Batang
        Expanded(
          child: ChartCard(controller: _controller, tabIndex: 0),
        ),
        const SizedBox(height: 16.0),

        // Panel Penjelasan Langkah
        ExplanationBox(
          stepExplanation: _controller.stepExplanation,
          isRunning: _controller.isRunning,
        ),
        const SizedBox(height: 16.0),

        // Tombol Aksi Sorting
        SortingControlRow(controller: _controller),
      ],
    );
  }

  // ==================== WIDGET TAB SEARCHING ====================
  Widget _buildSearchingTab() {
    // Check if array elements are currently in sorted order
    bool isDataSorted = true;
    for (int i = 0; i < _controller.numbers.length - 1; i++) {
      if (_controller.numbers[i] > _controller.numbers[i + 1]) {
        isDataSorted = false;
        break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Pemilih Algoritma Searching (Toggle)
        Row(
          children: [
            Expanded(
              child: AlgorithmSelector(
                algorithmName: 'Linear Search',
                isSelected: _controller.searchingAlgorithm == 'Linear',
                isEnabled: !_controller.isRunning,
                onTap: () => _controller.updateSearchingAlgorithm('Linear'),
              ),
            ),
            const SizedBox(width: 10.0),
            Expanded(
              child: AlgorithmSelector(
                algorithmName: 'Binary Search',
                isSelected: _controller.searchingAlgorithm == 'Binary',
                isEnabled: !_controller.isRunning,
                onTap: () => _controller.updateSearchingAlgorithm('Binary'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16.0),

        // Input Target Angka & Warning Baris jika Binary Search belum terurut
        Card(
          color: AppColors.cardBg,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Icon(Icons.gps_fixed, color: AppColors.accent),
                const SizedBox(width: 12.0),
                const Text('Cari Angka:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0)),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      color: AppColors.inputBg,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: TextField(
                      controller: _controller.searchController,
                      keyboardType: TextInputType.number,
                      enabled: !_controller.isRunning,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Cari...',
                      ),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Warn if Binary Search is selected but data is not yet sorted
        if (_controller.searchingAlgorithm == 'Binary' && !isDataSorted) ...[
          const SizedBox(height: 10.0),
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Colors.amber.shade900.withValues(alpha: 0.2),
              border: Border.all(color: Colors.amber.shade700, width: 1.0),
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: AppColors.accent, size: 20.0),
                const SizedBox(width: 10.0),
                const Expanded(
                  child: Text(
                    'Binary Search butuh data terurut!',
                    style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500, color: AppColors.accent),
                  ),
                ),
                ElevatedButton(
                  onPressed: _controller.isRunning ? null : _controller.instantSort,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.0)),
                  ),
                  child: const Text('Urutkan', style: TextStyle(fontSize: 11.0, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12.0),

        // Visualisasi Chart Batang (khusus searching)
        Expanded(
          child: ChartCard(controller: _controller, tabIndex: 1),
        ),
        const SizedBox(height: 12.0),

        // Panel Penjelasan Langkah
        ExplanationBox(
          stepExplanation: _controller.stepExplanation,
          isRunning: _controller.isRunning,
        ),
        const SizedBox(height: 12.0),

        // Tombol Aksi Searching
        SearchingControlRow(controller: _controller),
      ],
    );
  }
}

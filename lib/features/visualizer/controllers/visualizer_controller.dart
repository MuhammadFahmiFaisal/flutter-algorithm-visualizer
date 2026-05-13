import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class VisualizerController extends ChangeNotifier {
  // --- STATE DATA ---
  final List<int> numbers = List.generate(10, (index) => 0);
  final List<TextEditingController> controllers = List.generate(10, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(10, (_) => FocusNode());
  
  final TextEditingController searchController = TextEditingController(text: '32');

  // --- STATE ANIMASI & KONTROL ---
  bool isRunning = false;
  bool isSorted = false;
  bool isInputSaved = false; // Status apakah 10 angka sudah diinput & disimpan
  int speedMs = 1000; // Kecepatan default (1 detik per langkah)
  
  String sortingAlgorithm = 'Bubble'; // Pilihan: Bubble, Selection
  String searchingAlgorithm = 'Linear'; // Pilihan: Linear, Binary
  
  String stepExplanation = 'Masukkan 10 angka (1-99) terlebih dahulu atau klik "Acak Angka" untuk mengisi otomatis!';
  
  // Highlighting Indeks untuk Visualisasi
  int activeIndex1 = -1;
  int activeIndex2 = -1;
  int foundIndex = -1;
  
  // Variabel Pembantu Binary Search
  int binaryLow = -1;
  int binaryHigh = -1;
  int binaryMid = -1;

  VisualizerController() {
    _init();
  }

  void _init() {
    // Biarkan kosong di awal agar user wajib menginput sendiri terlebih dahulu
    for (int i = 0; i < 10; i++) {
      controllers[i].text = '';
      numbers[i] = 0;
    }

    // Listener untuk mengupdate list numbers secara realtime jika user mengetik angka baru
    for (int i = 0; i < 10; i++) {
      controllers[i].addListener(() {
        if (!isRunning) {
          final val = int.tryParse(controllers[i].text) ?? 0;
          numbers[i] = val;
          isSorted = false; // Reset status terurut jika data berubah
          _clearHighlightsNoNotify();
          notifyListeners();
        }
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _clearHighlightsNoNotify() {
    activeIndex1 = -1;
    activeIndex2 = -1;
    foundIndex = -1;
    binaryLow = -1;
    binaryHigh = -1;
    binaryMid = -1;
  }

  void clearHighlights() {
    _clearHighlightsNoNotify();
    notifyListeners();
  }

  // --- TAB BAR INTERACTION ---
  void onTabChanged(int index) {
    _clearHighlightsNoNotify();
    if (index == 0) {
      stepExplanation = 'Pilih algoritma pengurutan (Bubble / Selection) dan klik "Mulai Urutkan"!';
    } else {
      stepExplanation = 'Masukkan angka target yang dicari, pilih algoritma, lalu klik "Mulai Cari"!';
    }
    notifyListeners();
  }

  // --- SPEED CONTROL ---
  void updateSpeed(int newSpeedMs) {
    if (isRunning) return;
    speedMs = newSpeedMs;
    notifyListeners();
  }

  // --- ALGORITHM SELECTION ---
  void updateSortingAlgorithm(String algorithm) {
    if (isRunning) return;
    sortingAlgorithm = algorithm;
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Algoritma $algorithm Sort dipilih. Klik tombol "Mulai Urutkan" di bawah!';
    notifyListeners();
  }

  void updateSearchingAlgorithm(String algorithm) {
    if (isRunning) return;
    searchingAlgorithm = algorithm;
    _clearHighlightsNoNotify();
    stepExplanation = 'Algoritma $algorithm Search dipilih. Isi angka target dan klik tombol "Mulai Cari"!';
    notifyListeners();
  }

  // --- FITUR AUTO GENERATE RANDOM ---
  void generateRandomNumbers() {
    if (isRunning) return;
    final random = Random();
    for (int i = 0; i < 10; i++) {
      int r = random.nextInt(90) + 10; // Angka acak 2 digit (10 - 99)
      controllers[i].text = r.toString();
      numbers[i] = r;
    }
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = '10 Angka acak berhasil digenerate! Siap diurutkan atau dicari.';
    notifyListeners();
  }

  // --- FITUR RESET INPUT ---
  void resetInputs() {
    if (isRunning) return;
    for (int i = 0; i < 10; i++) {
      controllers[i].text = '0';
      numbers[i] = 0;
    }
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Input berhasil dikosongkan. Silakan isi angka baru!';
    notifyListeners();
  }

  // --- FITUR URUTKAN INSTAN (Shortcut untuk Binary Search) ---
  void instantSort() {
    numbers.sort();
    for (int i = 0; i < 10; i++) {
      controllers[i].text = numbers[i].toString();
    }
    isSorted = true;
    _clearHighlightsNoNotify();
    stepExplanation = 'Data berhasil diurutkan secara instan! Sekarang Anda bisa menjalankan Binary Search secara akurat.';
    notifyListeners();
  }

  // --- FITUR SIMPAN & PROSES 10 ANGKA (Wajib dijalankan pertama kali) ---
  bool saveAndProcessNumbers() {
    bool hasEmpty = false;
    for (int i = 0; i < 10; i++) {
      if (controllers[i].text.trim().isEmpty) {
        hasEmpty = true;
        break;
      }
    }

    if (hasEmpty) {
      stepExplanation = '⚠️ Gagal memproses! Harap isi ke-10 kotak angka di atas terlebih dahulu sebelum melanjutkan.';
      notifyListeners();
      return false;
    }

    isInputSaved = true;
    stepExplanation = '10 Angka sukses disimpan! Kunci input diaktifkan. Silakan pilih menu Sorting atau Searching di bawah untuk visualisasi!';
    notifyListeners();
    return true;
  }

  // --- FITUR EDIT KEMBALI INPUT ---
  void unlockNumbers() {
    if (isRunning) return;
    isInputSaved = false;
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Input dibuka kembali. Silakan ubah angka, lalu klik "Simpan & Proses 10 Angka" jika sudah selesai!';
    notifyListeners();
  }

  // --- STOP ACTIONS ---
  void stopExecution(String message) {
    isRunning = false;
    _clearHighlightsNoNotify();
    stepExplanation = message;
    notifyListeners();
  }

  // --- REVERT TO INPUT ---
  void revertToInitialInputs() {
    if (isRunning) return;
    for (int i = 0; i < 10; i++) {
      numbers[i] = int.tryParse(controllers[i].text) ?? 0;
    }
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Mengembalikan daftar angka ke input awal Anda.';
    notifyListeners();
  }

  // ==================== LOGIKA ALGORITMA SORTING ====================

  // 1. Bubble Sort
  Future<void> runBubbleSort() async {
    isRunning = true;
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Memulai proses Bubble Sort...';
    notifyListeners();

    List<int> arr = List.from(numbers);
    int n = arr.length;

    for (int i = 0; i < n - 1; i++) {
      for (int j = 0; j < n - i - 1; j++) {
        if (!isRunning) return; // Menghentikan jika tombol Stop ditekan

        activeIndex1 = j;
        activeIndex2 = j + 1;
        stepExplanation = 'Iterasi ke-${i + 1}, Membandingkan indeks $j (${arr[j]}) dan indeks ${j + 1} (${arr[j + 1]}).';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: speedMs));

        if (arr[j] > arr[j + 1]) {
          if (!isRunning) return;
          int temp = arr[j];
          arr[j] = arr[j + 1];
          arr[j + 1] = temp;

          numbers[j] = arr[j];
          numbers[j + 1] = arr[j + 1];
          stepExplanation = 'Karena ${arr[j + 1]} lebih kecil dari $temp, tukar posisi!';
          notifyListeners();
          await Future.delayed(Duration(milliseconds: speedMs));
        } else {
          stepExplanation = 'Karena ${arr[j]} <= ${arr[j + 1]}, posisinya sudah benar (tidak ditukar).';
          notifyListeners();
          await Future.delayed(Duration(milliseconds: speedMs));
        }
      }
    }

    isRunning = false;
    isSorted = true;
    _clearHighlightsNoNotify();
    stepExplanation = 'Selesai! Semua angka telah berhasil diurutkan dari terkecil ke terbesar menggunakan Bubble Sort.';
    notifyListeners();
  }

  // 2. Selection Sort
  Future<void> runSelectionSort() async {
    isRunning = true;
    isSorted = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Memulai proses Selection Sort...';
    notifyListeners();

    List<int> arr = List.from(numbers);
    int n = arr.length;

    for (int i = 0; i < n - 1; i++) {
      int minIdx = i;
      activeIndex1 = i;
      activeIndex2 = -1;
      stepExplanation = 'Langkah ke-${i + 1}: Asumsikan indeks $i (${arr[i]}) sebagai angka terkecil sementara.';
      notifyListeners();
      await Future.delayed(Duration(milliseconds: speedMs));

      for (int j = i + 1; j < n; j++) {
        if (!isRunning) return;

        activeIndex2 = j;
        stepExplanation = 'Memeriksa indeks $j (${arr[j]}). Apakah lebih kecil dari angka terkecil sementara (${arr[minIdx]})?';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: speedMs));

        if (arr[j] < arr[minIdx]) {
          minIdx = j;
          stepExplanation = 'Ya! Kita menemukan angka terkecil baru yaitu ${arr[minIdx]} di indeks $minIdx.';
          notifyListeners();
          await Future.delayed(Duration(milliseconds: speedMs));
        }
      }

      if (minIdx != i) {
        if (!isRunning) return;
        int temp = arr[i];
        arr[i] = arr[minIdx];
        arr[minIdx] = temp;

        numbers[i] = arr[i];
        numbers[minIdx] = arr[minIdx];
        activeIndex1 = i;
        activeIndex2 = minIdx;
        stepExplanation = 'Tukar angka awal di indeks $i ($temp) dengan angka terkecil baru di indeks $minIdx (${arr[i]}).';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: speedMs));
      } else {
        stepExplanation = 'Angka terkecil sudah berada di posisi yang benar (indeks $i). Tidak perlu ditukar.';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: speedMs));
      }
    }

    isRunning = false;
    isSorted = true;
    _clearHighlightsNoNotify();
    stepExplanation = 'Selesai! Seluruh angka telah diurutkan dengan sempurna menggunakan Selection Sort.';
    notifyListeners();
  }

  // ==================== LOGIKA ALGORITMA SEARCHING ====================

  // 1. Linear Search
  Future<void> runLinearSearch(int target) async {
    isRunning = true;
    _clearHighlightsNoNotify();
    stepExplanation = 'Memulai Linear Search mencari angka $target...';
    notifyListeners();

    for (int i = 0; i < numbers.length; i++) {
      if (!isRunning) return;

      activeIndex1 = i;
      stepExplanation = 'Memeriksa indeks $i: Apakah nilai ${numbers[i]} sama dengan angka target $target?';
      notifyListeners();
      await Future.delayed(Duration(milliseconds: speedMs));

      if (numbers[i] == target) {
        foundIndex = i;
        isRunning = false;
        activeIndex1 = -1;
        stepExplanation = 'DITEMUKAN! Angka $target ditemukan di indeks $i setelah memeriksa sebanyak ${i + 1} langkah.';
        notifyListeners();
        return;
      } else {
        stepExplanation = 'Tidak cocok! ${numbers[i]} tidak sama dengan $target. Melanjutkan ke elemen berikutnya.';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: speedMs));
      }
    }

    isRunning = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Selesai. Seluruh indeks sudah diperiksa, namun angka $target TIDAK ditemukan di dalam daftar.';
    notifyListeners();
  }

  // 2. Binary Search
  Future<void> runBinarySearch(int target) async {
    // Validasi apakah data sudah terurut
    bool isDataSorted = true;
    for (int i = 0; i < numbers.length - 1; i++) {
      if (numbers[i] > numbers[i + 1]) {
        isDataSorted = false;
        break;
      }
    }

    if (!isDataSorted) {
      stepExplanation = 'PENTING: Binary Search membutuhkan data yang sudah terurut secara alfabetis/numerik. Silakan lakukan Sorting terlebih dahulu atau gunakan tombol "Urutkan Instan"!';
      notifyListeners();
      return;
    }

    isRunning = true;
    _clearHighlightsNoNotify();
    binaryLow = 0;
    binaryHigh = numbers.length - 1;
    stepExplanation = 'Memulai Binary Search untuk angka $target. Menentukan rentang pencarian awal: Indeks $binaryLow sampai $binaryHigh.';
    notifyListeners();
    await Future.delayed(Duration(milliseconds: speedMs));

    while (binaryLow <= binaryHigh) {
      if (!isRunning) return;

      int mid = (binaryLow + binaryHigh) ~/ 2;
      binaryMid = mid;
      activeIndex1 = mid;
      stepExplanation = 'Menghitung indeks Tengah (Mid): (Low + High) / 2 = ($binaryLow + $binaryHigh) / 2 = Indeks $mid (Bernilai: ${numbers[mid]}).';
      notifyListeners();
      await Future.delayed(Duration(milliseconds: (speedMs * 1.5).round()));

      if (numbers[mid] == target) {
        foundIndex = mid;
        isRunning = false;
        stepExplanation = 'DITEMUKAN! Nilai Tengah (${numbers[mid]}) cocok dengan target $target. Angka ditemukan pada indeks $mid!';
        notifyListeners();
        return;
      } else if (numbers[mid] < target) {
        binaryLow = mid + 1;
        stepExplanation = 'Karena nilai tengah (${numbers[mid]}) lebih KECIL dari target ($target), maka target pasti ada di sebelah kanan Mid. Geser batas kiri (Low) menjadi Mid + 1 = ${mid + 1}.';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: (speedMs * 1.5).round()));
      } else {
        binaryHigh = mid - 1;
        stepExplanation = 'Karena nilai tengah (${numbers[mid]}) lebih BESAR dari target ($target), maka target pasti ada di sebelah kiri Mid. Geser batas kanan (High) menjadi Mid - 1 = ${mid - 1}.';
        notifyListeners();
        await Future.delayed(Duration(milliseconds: (speedMs * 1.5).round()));
      }
    }

    isRunning = false;
    _clearHighlightsNoNotify();
    stepExplanation = 'Pencarian selesai. Batas Low melewati batas High (Low > High), artinya angka $target TIDAK ada di dalam data.';
    notifyListeners();
  }
}

# UTS Pemrograman Mobile: Aplikasi Visualisasi Algoritma
**Aplikasi Pembelajaran Interaktif untuk Visualisasi Sorting & Searching**
*Disusun oleh Muhammad Fahmi Faisal (NIM: 2306061) - Teknik Informatika Kelas B*

---

## 📌 Identitas Mahasiswa
* **Nama** : Muhammad Fahmi Faisal
* **NIM**  : 2306061
* **Kelas**: Teknik Informatika - Kelas B
* **Matakuliah**: Pemrograman Mobile (UTS)

---

## 📸 Tangkapan Layar (Screenshots)
*Silakan letakkan berkas screenshot Anda di folder `screenshots/` dan ganti nama berkas di bawah ini agar muncul secara otomatis di halaman README.*

| Halaman Utama & Input | Simulasi Proses Sorting | Pencarian Binary Search |
| :---: | :---: | :---: |
| ![Input Angka](screenshots/input_screen.png) | ![Proses Sorting](screenshots/sorting_process.png) | ![Searching](screenshots/searching_process.png) |
| *Tampilan awal input 10 angka acak & proses simpan.* | *Visualisasi dinamis saat proses penukaran indeks Bubble/Selection.* | *Deteksi batas Low, High, dan Mid pada Binary Search.* |

---

## 📱 Deskripsi Aplikasi
Aplikasi ini adalah media visualisasi interaktif berbasis **Flutter** untuk mendemonstrasikan cara kerja algoritma **Sorting (Pengurutan)** dan **Searching (Pencarian)** secara langkah-demi-langkah menggunakan animasi grafik batang (*bar chart*) yang dinamis. 

Sesuai instruksi tugas, pengguna diwajibkan untuk menginput 10 angka terlebih dahulu sebelum dapat memilih dan menjalankan simulasi pengurutan maupun pencarian.

### ✨ Fitur UI Premium & Keunggulan Aplikasi
* **Glassmorphic Dark Theme**: Desain antarmuka modern yang futuristik, memanjakan mata, dengan harmoni gradien warna yang menawan.
* **Responsive Visual Bar Chart**: Batang grafis dinamis dilengkapi indikator teks nilai, animasi kelenturan (*curves*), dan efek pencahayaan menyala (*glow shadow*) pada elemen aktif yang sedang dibandingkan.
* **Interactive Controls**: Tombol *Play*, *Stop* instan, serta *Reset / Revert* ke data semula untuk menganalisis algoritma berulang kali.
* **Adaptive Delay Speed**: Pengatur kecepatan simulasi dari `0.2s` hingga `2.0s` per langkah kerja algoritma secara langsung.
* **Data-Protection Validation**: Batasan input otomatis maksimal 2 digit (1-99), validasi kolom kosong, serta enkapsulasi kunci visualisasi untuk menjaga konsistensi jalannya proses algoritma.

---

## 🏗️ Arsitektur Aplikasi (Standar Industri)
Aplikasi ini telah direstrukturisasi menggunakan pola arsitektur **MVVM (Model-View-ViewModel)** dengan struktur modular berbasis fitur (**Feature-Driven Clean Structure**). Hal ini memisahkan logika matematika/algoritma seutuhnya dari visual antarmuka pengguna demi kemudahan pemeliharaan (*maintainability*) dan pengujian (*unit testing*).

### 📂 Struktur Modular Berkas
```text
lib/
├── main.dart (Inisialisasi aplikasi sangat bersih) 📱
├── core/ (Konfigurasi global sistem)
│   ├── constants/
│   │   └── app_colors.dart (Token warna UI premium) 🎨
│   └── theme/
│       └── app_theme.dart (Konfigurasi ThemeData global) 🛠️
└── features/ (Modul fitur aplikasi)
    └── visualizer/
        ├── controllers/
        │   └── visualizer_controller.dart (Logika algoritma & status state) 🧠
        ├── screens/
        │   └── main_visualizer_screen.dart (Koordinator halaman utama) 📺
        └── widgets/ (Komponen UI modular & reusable) 🧩
            ├── student_header.dart (Informasi identitas mahasiswa)
            ├── input_grid.dart (Input grid angka responsif)
            ├── speed_slider.dart (Pengatur delay visualisasi)
            ├── explanation_box.dart (Box penjelasan langkah kerja)
            ├── algorithm_selector.dart (Toggle seleksi algoritma)
            ├── visual_bar.dart (Batang grafis individual)
            ├── chart_card.dart (Komposisi grafik batang visual)
            └── control_buttons.dart (Tombol aksi Sorting & Searching)
```

### 🧠 Penjelasan Aliran Data Reaktif (MVVM)
```mermaid
graph TD
    User([Interaksi User]) -->|Picu Aksi| VC[VisualizerController]
    VC -->|Lakukan Algoritma/Modifikasi State| StateChange{Ubah State}
    StateChange -->|notifyListeners| LB[ListenableBuilder]
    LB -->|Rebuild Efisien| Screen[MainVisualizerScreen]
    Screen -->|Render Data Baru| Widgets[Modular Widgets]
```

---

## 📚 Algoritma yang Digunakan & Langkah Kerjanya

Program ini mengimplementasikan **4 jenis algoritma**:

### 1. Bubble Sort (Sorting)
Bekerja dengan membandingkan dua elemen data yang berdampingan dari indeks awal sampai akhir, lalu menukarnya jika urutannya salah.
* **Langkah Kerja**:
  1. Mulai dari indeks pertama (indeks 0).
  2. Bandingkan nilai di indeks saat ini dengan indeks di sebelahnya (`nilai[j]` dengan `nilai[j+1]`).
  3. Jika nilai sebelah kiri lebih besar dari sebelah kanan, tukar posisi kedua nilai tersebut.
  4. Geser satu posisi ke kanan dan ulangi proses pembandingan sampai ujung rentang data.
  5. Proses ini diulang terus-menerus hingga seluruh angka berada di posisi terkecil ke terbesar.

```mermaid
graph TD
    A[Mulai dari Indeks 0] --> B{Apakah Nilai Kiri > Kanan?}
    B -- Ya --> C[Tukar Nilai] --> D[Geser ke Indeks Sebelahnya]
    B -- Tidak --> D
    D --> E{Apakah Sudah Sampai Batas Ujung?}
    E -- Belum --> B
    E -- Ya --> F[Ulangi Putaran untuk Sisa Data]
```

### 2. Selection Sort (Sorting)
Bekerja dengan cara menyapu seluruh array untuk mencari nilai terkecil, kemudian menempatkannya pada posisi terdepan yang belum terurut.
* **Langkah Kerja**:
  1. Tentukan indeks pertama yang belum terurut sebagai batas minimum sementara.
  2. Cari nilai paling kecil di antara sisa data di sebelah kanan batas tersebut.
  3. Jika ditemukan nilai yang lebih kecil dari batas minimum sementara, catat posisinya.
  4. Tukar nilai terkecil yang ditemukan tersebut dengan nilai yang berada di batas minimum sementara tadi.
  5. Pindahkan batas minimum sementara satu langkah ke kanan dan ulangi prosesnya.

### 3. Linear Search (Searching)
Pencarian dilakukan secara langsung dengan memeriksa elemen satu per satu dari awal sampai target ditemukan atau data habis.
* **Langkah Kerja**:
  1. Mulai pemeriksaan dari elemen pertama (indeks 0).
  2. Bandingkan nilai elemen saat ini dengan angka target yang dicari.
  3. Jika nilai sama/cocok, laporkan posisi indeksnya dan hentikan pencarian.
  4. Jika tidak cocok, geser pemeriksaan ke elemen berikutnya di sebelah kanan.
  5. Ulangi proses ini sampai akhir data.

### 4. Binary Search (Searching)
Pencarian cepat dengan membelah area data menjadi dua bagian secara berulang. **Syarat wajib: kumpulan data harus dalam keadaan terurut (sudah di-sort).**
* **Langkah Kerja**:
  1. Tentukan batas kiri (`Low = 0`) dan batas kanan (`High = 9`).
  2. Tentukan indeks tengah (`Mid = (Low + High) / 2`).
  3. Bandingkan nilai di posisi tengah (`Mid`) dengan nilai target:
     * Jika sama, pencarian sukses dan dihentikan.
     * Jika nilai tengah lebih kecil dari target, geser pencarian ke belahan kanan (`Low = Mid + 1`).
     * Jika nilai tengah lebih besar dari target, geser pencarian ke belahan kiri (`High = Mid - 1`).
  4. Ulangi proses di atas pada sisa area baru selama `Low <= High`.

```mermaid
graph TD
    A[Tentukan Batas Kiri & Kanan] --> B{Apakah Kiri <= Kanan?}
    B -- Tidak --> C[Target Tidak Ditemukan]
    B -- Ya --> D[Hitung Nilai Tengah Mid]
    D --> E{Apakah Nilai Mid == Target?}
    E -- Ya --> F[Sukses! Target Ditemukan]
    E -- Tidak --> G{Apakah Nilai Mid < Target?}
    G -- Ya --> H[Cari Belahan Kanan: Kiri = Mid + 1] --> B
    G -- Tidak --> I[Cari Belahan Kiri: Kanan = Mid - 1] --> B
```

---

## 📈 Perbandingan Kelebihan & Kekurangan Algoritma

| Kategori | Nama Algoritma | Kelebihan Utama | Kekurangan Utama |
| :--- | :--- | :--- | :--- |
| **Sorting** | **Bubble Sort** | Sederhana, mudah dipahami logikanya, serta representasi visual penukarannya sangat jelas. | Lambat dan kurang efisien untuk kumpulan data dalam skala besar. |
| **Sorting** | **Selection Sort** | Jumlah operasi pertukaran (*swap*) data sangat minim karena hanya terjadi maksimal sekali per putaran utama. | Proses pemindaian sisa data tetap memakan waktu lama meskipun data sudah hampir terurut. |
| **Searching** | **Linear Search** | Fleksibel karena tidak memerlukan prasyarat pengurutan data terlebih dahulu (bisa langsung dijalankan pada data acak). | Sangat lambat jika data yang dicari berjumlah besar karena harus memeriksa satu per satu dari awal. |
| **Searching** | **Binary Search** | Proses pencarian sangat cepat karena area pencarian konsisten dipotong setengah di setiap langkahnya. | Memiliki ketergantungan wajib pada algoritma sorting karena data harus diurutkan terlebih dahulu sebelum dicari. |

---

## 🚀 Cara Menjalankan Aplikasi

1. Buka folder proyek melalui terminal Anda:
   ```bash
   cd "uts_2306061_muhammadfahmifaisal"
   ```
2. Jalankan perintah unduh dependencies:
   ```bash
   flutter pub get
   ```
3. Lakukan pengujian analisis statis kode untuk memastikan tidak ada error sintaksis:
   ```bash
   flutter analyze
   ```
4. Jalankan aplikasi pada emulator Anda atau browser Google Chrome:
   ```bash
   flutter run -d chrome
   ```

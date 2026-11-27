# Tugas 12: Validasi Input dan Keamanan Praktis (RadiAct UNSAP Radio)

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

---

## 1. Deskripsi Singkat Pembaruan
Pada Tugas 12, aplikasi **RadiAct (UNSAP Radio)** diperbarui dengan menambahkan form pengajuan jadwal siaran baru beserta validasi input di sisi *client* (`Form`, `GlobalKey<FormState>`, dan `ValidasiJadwalService`), penerapan komunikasi HTTPS, prinsip *least privilege* pada akses file naskah, serta penyusunan `security-checklist.md` dan `validasi-input.md`.

## 2. Konfigurasi, Dependency dan Cara Menjalankan
- **Dependency (`pubspec.yaml`):** `http: ^1.2.2` dan `file_picker: ^8.1.2`.
- **Target Pengujian:** Google Chrome (Flutter Web).
- **Cara Menjalankan Aplikasi:**
  1. Jalankan `flutter pub get` pada direktori proyek untuk mengunduh package.
  2. Jalankan `flutter analyze` untuk memastikan tidak ada error kode.
  3. Jalankan `flutter run -d chrome` untuk membuka aplikasi di Google Chrome.
  4. Klik tombol **+ Tambah Jadwal** di pojok kanan atas untuk menguji form dan pesan error validator pada tiap kolom input.

## 3. Batasan Keamanan dan Pengujian
- **Validasi Sisi Client:** Validasi pada `ValidasiJadwalService` berfungsi memberikan umpan balik cepat kepada pengguna dan tidak menggantikan pemeriksaan otoritatif di sisi server.
- **Autentikasi dans Token:** Aplikasi belum memiliki fitur login dan penyimpanan token (`flutter_secure_storage`) karena masih menggunakan endpoint publik tanpa sesi pengguna.
- **Target Pengujian Web:** Pada browser Chrome, `file_picker` membaca data file sementara di memori (*bytes*) tanpa mengakses jalur folder lokal komputer dan belum mengunggah berkas ke server permanen.

## 4. Deklarasi Penggunaan AI
Gemini — membantu menyusun daftar skenario pengujian validasi dan meninjau kelengkapan item pada `security-checklist.md`; aturan validasi data, implementasi kode, dan pengujian aplikasi diverifikasi oleh penulis.

## 5. Struktur Folder
tugas-12/
├── lib/
│   ├── main.dart
│   └── services/
├── pubspec.yaml
├── quiz-pertemuan-12.md
├── README.md
├── refleksi.md
├── security-checklist.md
└── validasi-input.md
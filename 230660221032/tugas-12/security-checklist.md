# Security Checklist Project — Tugas 12 (RadiAct UNSAP Radio)

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

---

## 1. Daftar Pemeriksaan Keamanan

| No. | Risiko atau Pemeriksaan | Status | Bukti |
| :---: | :--- | :---: | :--- |
| 1 | Input wajib divalidasi | Selesai | `lib/services/validasi_jadwal_service.dart` (`validasiJudulProgram`, `validasiEmailPj`, `validasiTanggalSiaran`) dan `Form` dengan `GlobalKey<FormState>` pada `lib/main.dart` menolak input kosong saat tombol **Simpan Jadwal** ditekan. |
| 2 | Format input diperiksa | Selesai | Pemeriksaan pola email (`RegExp`), format tanggal `YYYY-MM-DD` (`DateTime.tryParse`), batas karakter, larangan `<`/`>` pada `validasi_jadwal_service.dart`, serta cek ekstensi `.pdf`/`.doc`/`.docx` dan ukuran maks 2 MB pada `lib/services/file_naskah_service.dart`. |
| 3 | HTTPS digunakan untuk data sensitif | Selesai | Variabel `_baseUrl` pada `lib/services/integrasi_service.dart` menggunakan protokol terenkripsi `https://jsonplaceholder.typicode.com`. |
| 4 | Token tidak ditulis pada source code | Selesai | Pemeriksaan seluruh file di `lib/` (`main.dart`, `integrasi_service.dart`, `file_naskah_service.dart`, `validasi_jadwal_service.dart`) bebas dari *hardcoded* token, password, maupun API key rahasia. |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ada pemanggilan `print()` atau `debugPrint()` yang mencetak header otorisasi, token, maupun data kredensial pengguna di seluruh kode proyek. |
| 6 | Token dihapus saat logout | Belum | Fitur autentikasi/login dan penyimpanan token sesi (`flutter_secure_storage`) belum diimplementasikan pada tahap ini karena aplikasi masih menggunakan endpoint publik tanpa sesi login. |
| 7 | Permission sesuai fitur | Selesai | Penerapan prinsip *least privilege* pada `lib/services/file_naskah_service.dart`: akses pemilih file (`file_picker`) hanya dipicu saat pengguna menekan tombol **Lampirkan Naskah**, tanpa meminta izin kamera, lokasi, atau mikrofon. |
| 8 | Permission ditolak ditangani | Selesai | Blok `try-catch` (`PlatformException`) pada `file_naskah_service.dart` dan handler `_lampirkanFileNaskah` pada `main.dart` mencegah aplikasi *crash*, menampilkan banner peringatan merah, serta menyediakan tombol **Coba Lagi**. |
| 9 | Pesan error tidak membocorkan data | Selesai | Seluruh pesan error pada `validasi_jadwal_service.dart`, `integrasi_service.dart`, dan `file_naskah_service.dart` menggunakan pesan ramah pengguna yang informatif tanpa menampilkan *stack trace*, struktur database, atau kredensial internal. |
| 10 | Dependency dan batasan didokumentasikan | Selesai | Tercatat pada `pubspec.yaml` (`http: ^1.2.2`, `file_picker: ^8.3.7`) serta dijelaskan secara rinci pada bagian batasan keamanan dan pengujian target Web di `README.md`. |

---

## 2. Dokumentasi Penggunaan Token dan Permission
- **Penggunaan Token:** Pada versi pengembangan saat ini, aplikasi **RadiAct** belum menerapkan fitur autentikasi pengguna sehingga belum menyimpan token pada perangkat. Jika fitur login ditambahkan pada tahap berikutnya, token akan disimpan menggunakan `flutter_secure_storage` dan dihapus saat pengguna melakukan *logout*.
- **Penggunaan Permission:** Fitur satu-satunya yang berinteraksi dengan perangkat adalah pemilihan dokumen naskah (`file_picker`). Sesuai prinsip *least privilege*, dialog akses file hanya dibuka ketika Penanggung Jawab menekan tombol **Lampirkan Naskah**, dan jika pengguna membatalkan (`null`) atau izin ditolak, aplikasi tetap berjalan stabil tanpa menghapus data sebelumnya.
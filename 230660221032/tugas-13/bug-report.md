# Bug Report — Tugas 13

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

| Bagian | Isi |
| :--- | :--- |
| **ID bug** | `BUG-01` |
| **Skenario reproduksi** | 1. Buka aplikasi **RadiAct**.<br>2. Tekan tombol **Tambah Jadwal** di pojok kanan atas.<br>3. Isi seluruh field wajib dengan data valid (`Judul Program`, `Email PJ`, dan `Tanggal Siaran`).<br>4. Tekan tombol **Simpan Jadwal** dua kali secara cepat (*double tap*) atau ajukan ulang jadwal dengan judul dan tanggal yang sama persis. |
| **Expected result** | Tombol **Simpan Jadwal** langsung dinonaktifkan segera setelah diklik pertama kali sehingga hanya satu jadwal yang tersimpan di daftar, dan jadwal dengan judul serta tanggal yang identik ditolak agar tidak terjadi duplikasi data. |
| **Actual result** | Sebelum perbaikan, tombol **Simpan Jadwal** tetap aktif selama proses penyimpanan dan tidak ada pengecekan duplikasi judul + tanggal, sehingga jadwal yang sama persis dapat masuk lebih dari satu kali ke daftar siaran. |
| **Dugaan penyebab** | Pada fungsi `_bukaFormTambahJadwal()` di `lib/main.dart`, tombol `FilledButton` (`Simpan Jadwal`) tidak memiliki variabel state pengunci proses (`sedangMenyimpan`) dan tidak melakukan pemeriksaan apakah kombinasi `judul` dan `tanggal` sudah ada di list `_semuaJadwal`. |
| **Perbaikan** | 1. Menambahkan variabel state lokal `bool sedangMenyimpan = false;` di dalam `StatefulBuilder` dialog form pada `lib/main.dart`.<br>2. Menonaktifkan tombol **Simpan Jadwal**, **Batal**, dan dropdown divisi saat `sedangMenyimpan == true`, serta mengubah label tombol menjadi `'Menyimpan...'`.<br>3. Menambahkan validasi pengecekan duplikasi berdasarkan kesamaan `judul` (case-insensitive) dan `tanggal` pada `_semuaJadwal` sebelum data dimasukkan ke daftar. |
| **Test regresi** | Dijalankan pengujian manual (**TC-06**) dan widget test otomatis **TC-W02** pada `test/widget_test.dart` (`flutter test`). Hasil: seluruh 6 pengujian unit dan widget test lulus (`+6: All tests passed!`) dan `flutter analyze` bersih (`No issues found!`). |
# Validasi Input — Tugas 12 (RadiAct UNSAP Radio)

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

---

## 1. Tabel Aturan Validasi Input

| Input | Aturan Client | Pemeriksaan Server | Pesan Error |
| :--- | :--- | :--- | :--- |
| **Judul Program** (`TextFormField`) | Wajib diisi (`trim()`), panjang minimal 3 karakter dan maksimal 60 karakter (`ValidasiJadwalService.validasiJudulProgram`). | Memeriksa tipe data string, tidak kosong, batas panjang kolom database, dan duplikasi judul pada jadwal yang sama. | - `Judul program wajib diisi.`<br>- `Judul program minimal 3 karakter.`<br>- `Judul program maksimal 60 karakter.` |
| **Divisi Produksi** (`DropdownButtonFormField`) | Nilai dipilih dari daftar pilihan baku Divisi. | Memvalidasi ID/kode divisi terdaftar di tabel master divisi dan hak akses pengguna terhadap divisi tersebut. | `Divisi produksi tidak valid atau tidak terdaftar.` |
| **Email Penanggung Jawab / PJ** (`TextFormField`) | Wajib diisi (`trim()`), maksimal 100 karakter, dan sesuai pola format email standar (`RegExp`) (`ValidasiJadwalService.validasiEmailPj`). | Memeriksa format email valid, keaktifan akun PJ di sistem, serta otorisasi peran sebagai PJ program. | - `Email penanggung jawab wajib diisi.`<br>- `Email maksimal 100 karakter.`<br>- `Format email tidak valid (contoh: pj@unsap.ac.id).` |
| **Tanggal Siaran** (`TextFormField`) | Wajib diisi (`trim()`), format `YYYY-MM-DD` (`DateTime.tryParse`), dan tidak boleh sebelum tanggal hari ini (`ValidasiJadwalService.validasiTanggalSiaran`). | Memvalidasi format tanggal ISO, jam tayang tersedia, dan memastikan tidak terjadi bentrok jadwal siaran di studio. | - `Tanggal siaran wajib diisi (format YYYY-MM-DD).`<br>- `Format tanggal tidak valid. Gunakan YYYY-MM-DD (contoh: 2026-12-10).`<br>- `Tanggal siaran tidak boleh sebelum hari ini.` |
| **Catatan Produksi** (`TextFormField`) | Opsional (`trim()`), maksimal 150 karakter, serta menolak karakter tag HTML `<` atau `>` (`ValidasiJadwalService.validasiCatatan`). | Sanitasi karakter berbahaya (*XSS/SQL injection*), pembersihan whitespace, dan batas kapasitas kolom teks. | - `Catatan maksimal 150 karakter.`<br>- `Catatan tidak boleh mengandung karakter < atau >.` |
| **File Naskah Siaran** (`FileNaskahService`) | Ekstensi wajib `.pdf`, `.doc`, atau `.docx`, ukuran file maksimal 2 MB, dan wajib terlampir sebelum status diubah ke *Tayang*. | Verifikasi tipe MIME asli file (*magic bytes*), pemindaian keamanan file, dan batas ukuran unggahan pada server. | - `Format file tidak didukung. Gunakan PDF, DOC, atau DOCX.`<br>- `Ukuran file melebihi batas maksimal 2 MB.`<br>- `Lampirkan file naskah (PDF/DOC/DOCX) terlebih dahulu sebelum memilih Tayang.` |

---

## 2. Lokasi Validator dan Cara Pengujian
- **Lokasi Kode Validator:**
  - `lib/services/validasi_jadwal_service.dart`: Berisi 4 fungsi validator form (`validasiJudulProgram`, `validasiEmailPj`, `validasiTanggalSiaran`, dan `validasiCatatan`).
  - `lib/main.dart` (method `_bukaFormTambahJadwal`): Menghubungkan validator ke widget `Form` menggunakan `GlobalKey<FormState>` dengan `AutovalidateMode.onUserInteraction`.
  - `lib/services/file_naskah_service.dart` dan `lib/services/integrasi_service.dart`: Memvalidasi format/ukuran file naskah serta syarat kelengkapan naskah sebelum status berubah ke *Tayang*.
- **Cara Menguji Kondisi Gagal dan Berhasil:**
  1. Jalankan `flutter run -d chrome`, lalu klik tombol **Tambah Jadwal** di pojok kanan atas.
  2. **Uji Gagal:** Klik **Simpan Jadwal** saat semua kolom kosong (muncul pesan wajib diisi), masukkan email tanpa `@` (muncul error format email), masukkan tanggal kemarin seperti `2025-01-01` (muncul error tanggal lampau), dan masukkan tanda `<script>` pada catatan (muncul error karakter `<` atau `>`).
  3. **Uji Berhasil:** Isi seluruh kolom sesuai aturan (contoh: Judul `Bincang Kampus Sore`, Email `pj.redaksi@unsap.ac.id`, Tanggal `2026-12-10`), lalu klik **Simpan Jadwal** — kartu jadwal baru berhasil ditambahkan ke daftar.
# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

*(Contoh ilustrasi pada jawaban menggunakan studi kasus aplikasi Absensi Kampus)*

## Soal 1 — Validasi Client dan Server
- **Perbedaan Validasi Client dan Server:**
  - **Validasi Client:** Dijalankan langsung di perangkat pengguna (misalnya lewat form Flutter) sebelum data dikirim ke jaringan. Tujuannya memberi peringatan cepat kalau ada input yang kosong atau formatnya salah.
  - **Validasi Server:** Dijalankan di sisi backend sebelum data diproses atau disimpan ke database. Tujuannya menjaga aturan bisnis dan memastikan data yang masuk benar-benar valid dan aman.
- **Alasan Validasi Form Flutter Tidak Cukup:**
  Kode aplikasi di HP pengguna bisa dimodifikasi atau dilewati dengan mengirim request langsung ke API menggunakan tools seperti Postman atau cURL. Misalnya pada aplikasi **absensi kampus**, meskipun form Flutter sudah membatasi waktu absen atau format NIM, orang lain tetap bisa mengirim data absensi palsu langsung ke endpoint API jika server tidak melakukan pengecekan ulang.


## Soal 2 — HTTPS dan Token
- **Risiko yang Terjadi:**
  Endpoint `http://` mengirim data dalam bentuk teks biasa (*plaintext*) tanpa enkripsi. Jika mahasiswa mengakses aplikasi lewat Wi-Fi publik kampus, pihak lain di jaringan yang sama bisa menyadap lalu lintas data, membaca token login, lalu memakai token tersebut untuk masuk ke akun korban.
- **Perbaikan yang Harus Dilakukan:**
  1. Mengganti seluruh alamat endpoint menjadi **`https://`** supaya komunikasi terenkripsi menggunakan TLS.
  2. Memastikan aplikasi tidak mematikan validasi sertifikat SSL/TLS server.
  3. Mengirim token lewat header HTTP (`Authorization: Bearer <token>`), bukan lewat URL, agar tidak ikut tersimpan di riwayat browser atau log server.

## Soal 3 — Secure Storage
- **Alasan Token Disimpan di Penyimpanan Aman Platform:**
  - **Bukan di Source Code:** Kalau token ditulis langsung di kode program, siapa pun yang membuka repository Git atau membongkar file APK bisa langsung melihat dan menyalin token tersebut.
  - **Bukan di Log:** Mencetak token lewat `print()` membuat token muncul di konsol debug dan rawan terbaca saat aplikasi error atau dilakukan pengecekan log.
  - **Penyimpanan Aman Platform:** Package seperti `flutter_secure_storage` memakai fitur enkripsi bawaan sistem operasi (**Keystore** di Android dan **Keychain** di iOS), sehingga token terenkripsi dan tidak bisa dibaca sembarang aplikasi lain.
- **Tindakan Saat Pengguna Logout:**
  Aplikasi harus langsung **menghapus token dari penyimpanan aman** (`delete()`), membersihkan data sesi pengguna yang tersimpan di memori aplikasi, dan memanggil endpoint logout server (jika tersedia) agar token lama tidak bisa dipakai lagi.

## Soal 4 — Permission
- **Analisis Masalah:**
  Meminta izin kamera sejak aplikasi pertama kali dibuka melanggar prinsip ***least privilege*** (meminta akses seminimal mungkin sesuai kebutuhan). Pengguna belum tahu untuk apa kamera digunakan sehingga cenderung langsung menekan **Tolak (Deny)**. Akibatnya, saat pengguna benar-benar membuka form absensi selfie, fitur kamera justru gagal berjalan.
- **Alur Permission yang Lebih Tepat:**
  1. **Minta izin saat dibutuhkan (*just-in-time*):** Munculkan dialog izin kamera hanya ketika mahasiswa membuka form absensi dan menekan tombol **Ambil Foto**.
  2. **Beri penjelasan singkat:** Tampilkan keterangan tujuan penggunaan kamera (misalnya untuk verifikasi kehadiran) sebelum dialog izin muncul.
  3. **Tangani kondisi ditolak:** Jika pengguna menolak izin, tangkap error-nya agar aplikasi tidak *crash*, lalu tampilkan pesan arahan untuk mengaktifkan izin kamera di pengaturan perangkat.

## Soal 5 — Security Checklist
Lima pemeriksaan keamanan pada aplikasi **Absensi Kampus** beserta buktinya:

1. **Input wajib dan format data divalidasi pada form**
   - **Bukti:** Kode fungsi `validator` pada `TextFormField` (cek kolom kosong dan format NIM) serta hasil pengujian form saat menampilkan pesan error merah ketika input salah.
2. **Komunikasi API menggunakan protokol terenkripsi HTTPS**
   - **Bukti:** Konfigurasi variabel `baseUrl` pada file service jaringan yang menggunakan awalan `https://`.
3. **Token dan kredensial tidak ditulis di source code maupun log**
   - **Bukti:** Hasil pengecekan seluruh file di folder `lib/` dan tampilan konsol log saat aplikasi dijalankan yang bebas dari teks token atau password.
4. **Permission perangkat diminta sesuai fitur yang dipakai**
   - **Bukti:** Kode pemanggilan izin kamera dan lokasi yang diletakkan di dalam tombol **Absen Sekarang**, bukan di halaman awal (`main.dart`).
5. **Pesan error ramah pengguna dan tidak membocorkan detail teknis**
   - **Bukti:** Blok `try-catch` yang menampilkan pesan sederhana seperti *"Gagal mengirim absensi, periksa koneksi internet"* tanpa menampilkan *stack trace* atau pesan error database ke layar.
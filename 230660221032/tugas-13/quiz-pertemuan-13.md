# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  
**Mata Kuliah** : Pemrograman Aplikasi Bergerak  

### Soal 1 — Test Case
**Komponen utama test case:**
1. **ID Test Case**: Kode unik pengenal skenario pengujian (misalnya `TC-01`).
2. **Skenario / Judul Pengujian**: Deskripsi singkat fitur atau kondisi yang diuji.
3. **Kondisi Awal (*Precondition*)**: Keadaan sistem atau data sebelum pengujian dijalankan.
4. **Langkah Pengujian (*Test Steps*)**: Urutan tindakan konkret yang dilakukan penguji.
5. **Data Uji (*Test Data*)**: Nilai masukan spesifik yang digunakan saat pengujian.
6. **Expected Result**: Keluaran atau perilaku sistem yang seharusnya terjadi sesuai spesifikasi.
7. **Actual Result**: Keluaran nyata yang dihasilkan sistem saat pengujian dijalankan.
8. **Status**: Kesimpulan hasil pengujian (**Lulus** / **Gagal**).

**Perbedaan *Expected Result* dengan *Actual Result*:**
* **Expected Result** disusun sebelum pengujian dilakukan berdasarkan kebutuhan/spesifikasi sistem (acuan kebenaran yang diinginkan).
* **Actual Result** dicatat setelah pengujian dijalankan berdasarkan perilaku nyata aplikasi di lapangan. Apabila *actual result* tidak sesuai dengan *expected result*, maka skenario dinyatakan **Gagal** dan menjadi dasar temuan bug.

### Soal 2 — Jenis Testing
* **Static Analysis (`flutter analyze`)**: Pemeriksaan kode sumber secara otomatis tanpa menjalankan aplikasi untuk mendeteksi kesalahan sintaks, tipe data, variabel tidak terpakai, serta pelanggaran aturan *linting*.
* **Unit Test**: Pengujian otomatis pada bagian terkecil kode secara terisolasi (seperti fungsi validasi atau *service* logika bisnis) tanpa melibatkan antarmuka pengguna (UI).
* **Widget Test**: Pengujian otomatis pada komponen antarmuka Flutter secara terisolasi di lingkungan simulasi untuk memverifikasi rendering tampilan, input teks, klik tombol, dan perubahan state UI.
* **Integration Test**: Pengujian otomatis menyeluruh (*end-to-end*) yang menjalankan aplikasi secara utuh pada perangkat atau emulator untuk menguji alur antarhalaman serta interaksi nyata dengan layanan eksternal/perangkat.
* **Manual Functional Test**: Pengujian yang dilakukan langsung oleh manusia sesuai skenario *test case* untuk mengevaluasi alur penggunaan nyata, responsivitas visual, serta kondisi seperti jaringan terputus atau pemilihan file perangkat.

### Soal 3 — Widget Test
* **`pumpWidget()`**: Merender dan membangun *widget tree* yang akan diuji ke dalam lingkungan pengujian `WidgetTester` (bertindak seperti `runApp()` versi pengujian).
* **`find`**: Objek pencari (*Finder*) untuk menemukan widget tertentu di dalam layar pengujian berdasarkan teks (`find.text`), tipe widget (`find.byType`), key (`find.byKey`), atau ikon (`find.byIcon`).
* **`tap()`**: Mensimulasikan interaksi ketukan/klik pengguna pada widget target yang telah ditemukan oleh `find`.
* **`pump()`**: Memicu pembangunan ulang frame (*rebuild*) UI setelah terjadi perubahan state atau aksi interaksi, sehingga tampilan terbaru dapat diperiksa.
* **`expect()`**: Melakukan verifikasi (*assertion*) dengan membandingkan hasil aktual di layar atau nilai variabel terhadap *expected result* yang ditentukan.

### Soal 4 — Debugging
Langkah debugging berbasis bukti untuk menangani tombol simpan yang menghasilkan dua data saat ditekan dua kali:
1. **Reproduksi Bug Secara Konsisten**: Jalankan aplikasi, isi form dengan data valid, lalu tekan tombol **Simpan** dua kali secara cepat (*double tap*) untuk memastikan masalah muncul kembali dan mencatat kondisi pastinya.
2. **Amati Bukti pada State & Log**: Periksa daftar data yang tersimpan (terbukti muncul dua entri dengan judul dan tanggal yang sama persis) dan tambahkan `debugPrint` atau *breakpoint* pada handler `onPressed` untuk memantau berapa kali fungsi simpan terpanggil.
3. **Isolasi Penyebab di Kode Sumber**: Telusuri fungsi `onPressed` pada tombol **Simpan**. Ditemukan bahwa tombol tidak memiliki state pengunci proses (`sedangMenyimpan`) sehingga tetap aktif saat diklik kedua kali, serta tidak ada pengecekan duplikasi data sebelum item ditambahkan ke daftar.
4. **Terapkan Perbaikan Terarah**: Tambahkan state pengunci (`sedangMenyimpan = true`) untuk menonaktifkan tombol segera setelah klik pertama dan tambahkan validasi penolakan apabila kombinasi judul dan tanggal sudah terdaftar.
5. **Verifikasi & Uji Regresi**: Ulangi skenario klik ganda secara manual dan melalui *widget test* untuk membuktikan hanya satu data yang tersimpan dan tidak merusak validasi input lainnya.

### Soal 5 — Regresi
**Alasan test yang sudah lulus perlu dijalankan kembali:**
Perubahan atau perbaikan kode pada satu bagian dapat secara tidak sengaja merusak logika, validasi, atau state pada fitur lain yang sebelumnya sudah berjalan normal (*regression bug*). Menjalankan ulang seluruh test suite setelah perbaikan memastikan bahwa bug lama benar-benar teratasi sekaligus menjamin fitur lain tetap berfungsi sesuai harapan.

**Contoh pada form pengajuan:**
Ketika kita menambahkan state pengunci tombol (`sedangMenyimpan`) dan pengecekan duplikasi judul + tanggal pada tombol **Simpan Jadwal**, terdapat risiko logika baru tersebut menghalangi pengiriman form valid pertama kali atau melewati pengecekan field kosong. Dengan menjalankan ulang unit test dan widget test sebelumnya (`TC-U01` hingga `TC-W02`), kita dapat memastikan form tetap menolak input kosong/email salah, tetap berhasil menyimpan pengajuan baru yang valid, dan menolak data duplikat.

### Soal 6 — Integritas Testing
Menghapus *assertion* (`expect`) atau mengubah *expected result* agar sesuai dengan hasil yang salah merupakan praktik yang keliru karena **tujuan pengujian adalah memverifikasi kebenaran perilaku aplikasi terhadap spesifikasi, bukan sekadar menghasilkan status hijau ("All tests passed")**. Tindakan tersebut menutupi bug yang sebenarnya masih ada, menghilangkan fungsi pengaman regresi di masa depan, serta berisiko meloloskan aplikasi yang cacat ke pengguna akhir. Ketika test gagal, yang harus diperbaiki adalah logika kode aplikasinya (atau memastikan *expected result* memang sesuai spesifikasi awal), bukan memalsukan kriteria pengujiannya.
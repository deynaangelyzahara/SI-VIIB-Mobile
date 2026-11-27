# Refleksi — Tugas 12 (RadiAct UNSAP Radio)

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

1. Risiko keamanan paling penting pada project adalah masuknya data jadwal yang tidak valid atau berbahaya serta potensi kebocoran data apabila komunikasi jaringan dan akses file perangkat tidak dibatasi.
2. Mitigasi yang dipilih adalah menerapkan validasi form dan sanitasi input di sisi client melalui `ValidasiJadwalService`, memastikan endpoint API menggunakan protokol `https://`, serta membatasi akses file (`file_picker`) sesuai prinsip *least privilege* hanya saat tombol lampiran ditekan.
3. Hal yang masih perlu diperbaiki adalah penambahan sistem autentikasi dengan penyimpanan token aman menggunakan `flutter_secure_storage` serta penerapan validasi ulang di sisi server backend.
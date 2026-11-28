# Tugas 13 — Test Case dan Bug Fixes (RadiAct UNSAP Radio)

**Nama**  : Deyna Angeliawati Zahara  
**NPM**   : 230660221032  
**Kelas** : SI VII B  

## Deskripsi Singkat
Folder `tugas-13/` berisi hasil pengujian fungsional, pengujian otomatis (`unit test` dan `widget test`), proses debugging, serta perbaikan bug duplikasi jadwal siaran (`BUG-01`) pada aplikasi **RadiAct — UNSAP Radio**.

## Perintah Menjalankan
- `flutter pub get`
- `flutter analyze`
- `flutter test`
- `flutter run -d chrome`

## Hasil Test
![hasil-test.png](hasil-test.png)

## Batasan Pengujian
- Pengujian otomatis (`flutter test`) hanya menguji logika validasi input, aturan perubahan status, dan interaksi form simpan jadwal karena koneksi internet ke API eksternal diblokir secara bawaan saat `flutter test` berjalan.
- Skenario pemuatan data jadwal dari server API, kondisi jaringan offline, serta pemilihan file naskah dari penyimpanan perangkat (`file_picker`) diverifikasi secara manual dengan menjalankan aplikasi di browser (`flutter run -d chrome`).

## Struktur Berkas
```text
tugas-13/
├── lib/
│   ├── main.dart                         
│   └── services/
│       ├── file_naskah_service.dart      
│       ├── integrasi_service.dart        
│       └── validasi_jadwal_service.dart  
├── test/
│   └── widget_test.dart                  
├── bug-report.md 
├── hasil-test.png 
├── pubspec.yaml                          
├── quiz-pertemuan-13.md                 
├── README.md
├── refleksi.md                         
└── test-case.md                     
```
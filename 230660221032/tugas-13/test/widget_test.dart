import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:radiact_tugas13/main.dart';
import 'package:radiact_tugas13/services/integrasi_service.dart';
import 'package:radiact_tugas13/services/validasi_jadwal_service.dart';

void main() {
  group('Unit Test ValidasiJadwalService', () {
    test('TC-U01: Judul program kosong mengembalikan pesan wajib diisi', () {
      expect(
        ValidasiJadwalService.validasiJudulProgram('   '),
        'Judul program wajib diisi.',
      );
    });

    test('TC-U02: Format email PJ salah mengembalikan pesan error', () {
      expect(
        ValidasiJadwalService.validasiEmailPj('redaksi@'),
        'Format email tidak valid (contoh: pj@unsap.ac.id).',
      );
    });

    test('TC-U03: Tanggal siaran tidak sesuai YYYY-MM-DD ditolak', () {
      expect(
        ValidasiJadwalService.validasiTanggalSiaran('10-12-2026'),
        'Format tanggal tidak valid. Gunakan YYYY-MM-DD (contoh: 2026-12-10).',
      );
    });

    test('TC-U04: Aturan bisnis tolak status Tayang jika naskah kosong', () {
      final jadwalTanpaNaskah = JadwalTerintegrasi(
        id: 1,
        userId: 1,
        judul: 'Berita Pagi',
        divisi: 'DIVISI REDAKSI',
        tanggal: '2026-12-10',
        catatan: 'Catatan test',
        namaPenanggungJawab: 'Deyna',
        emailPenanggungJawab: 'deyna@unsap.ac.id',
        status: StatusJadwal.progres,
      );

      expect(
        IntegrasiService.validasiPerubahanStatus(
          jadwalTanpaNaskah,
          StatusJadwal.tayang,
        ),
        isNotNull,
      );
    });
  });

  group('Widget Test HalamanIntegrasiJadwal', () {
    testWidgets('TC-W01: Menampilkan halaman utama dan tombol Tambah Jadwal', (
      tester,
    ) async {
      await tester.pumpWidget(const RadiActIntegrasiApp());
      await tester.pump();

      expect(find.text('RadiAct'), findsOneWidget);
      expect(find.text('Hallo Deyna! Selamat Datang.'), findsOneWidget);
      expect(find.text('Tambah Jadwal'), findsOneWidget);
    });

    testWidgets(
      'TC-W02: Form tambah jadwal menolak input kosong dan mencegah duplikasi',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(const RadiActIntegrasiApp());
        await tester.pump();

        // Buka dialog tambah jadwal
        await tester.tap(find.text('Tambah Jadwal'));
        await tester.pumpAndSettle();

        expect(find.text('Ajukan Jadwal Siaran Baru'), findsOneWidget);

        // Tekan Simpan Jadwal dalam kondisi field kosong
        await tester.tap(find.text('Simpan Jadwal'));
        await tester.pump();

        expect(find.text('Judul program wajib diisi.'), findsOneWidget);
        expect(
            find.text('Email penanggung jawab wajib diisi.'), findsOneWidget);

        // Isi semua field dengan data valid (tanggal masa depan 2027-01-15)
        final fields = find.byType(TextFormField);
        await tester.enterText(fields.at(0), 'Bincang Kampus Sore');
        await tester.enterText(fields.at(1), 'pj.redaksi@unsap.ac.id');
        await tester.enterText(fields.at(2), '2027-01-15');
        await tester.enterText(fields.at(3), 'Siap rekaman studio 1');
        await tester.pump();

        // Tekan Simpan Jadwal
        await tester.tap(find.text('Simpan Jadwal'));
        await tester.pumpAndSettle();

        // Pastikan banner konfirmasi berhasil tampil
        expect(
          find.text(
            'Jadwal "Bincang Kampus Sore" berhasil ditambahkan setelah lolos validasi.',
          ),
          findsOneWidget,
        );

        // Uji regresi BUG-01: coba masukkan jadwal & tanggal yang sama lagi
        await tester.tap(find.text('Tambah Jadwal'));
        await tester.pumpAndSettle();

        final fieldsUlang = find.byType(TextFormField);
        await tester.enterText(fieldsUlang.at(0), 'Bincang Kampus Sore');
        await tester.enterText(fieldsUlang.at(1), 'pj.redaksi@unsap.ac.id');
        await tester.enterText(fieldsUlang.at(2), '2027-01-15');
        await tester.pump();

        await tester.tap(find.text('Simpan Jadwal'));
        await tester.pump();

        expect(
          find.text(
            'Jadwal dengan judul dan tanggal yang sama sudah terdaftar.',
          ),
          findsOneWidget,
        );
      },
    );
  });
}

class ValidasiJadwalService {
  /// 1. Validator Judul Program: Wajib diisi dengan batas panjang (3 - 60 karakter)
  static String? validasiJudulProgram(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Judul program wajib diisi.';
    }
    if (teks.length < 3) {
      return 'Judul program minimal 3 karakter.';
    }
    if (teks.length > 60) {
      return 'Judul program maksimal 60 karakter.';
    }
    return null;
  }

  /// 2. Validator Email PJ: Wajib diisi dan format email valid
  static String? validasiEmailPj(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email penanggung jawab wajib diisi.';
    }
    if (email.length > 100) {
      return 'Email maksimal 100 karakter.';
    }
    final polaEmail = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
    if (!polaEmail.hasMatch(email)) {
      return 'Format email tidak valid (contoh: pj@unsap.ac.id).';
    }
    return null;
  }

  /// 3. Validator Tanggal Siaran: Wajib diisi, format YYYY-MM-DD, dan tidak boleh lampau
  static String? validasiTanggalSiaran(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Tanggal siaran wajib diisi (format YYYY-MM-DD).';
    }
    final tanggal = DateTime.tryParse(teks);
    if (tanggal == null || teks.length != 10) {
      return 'Format tanggal tidak valid. Gunakan YYYY-MM-DD (contoh: 2026-12-10).';
    }
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    if (tanggal.isBefore(hariIni)) {
      return 'Tanggal siaran tidak boleh sebelum hari ini.';
    }
    return null;
  }

  /// 4. Validator Catatan Produksi: Sanitasi karakter tag dan batas 150 karakter
  static String? validasiCatatan(String? value) {
    final catatan = value?.trim() ?? '';
    if (catatan.length > 150) {
      return 'Catatan maksimal 150 karakter.';
    }
    if (catatan.contains('<') || catatan.contains('>')) {
      return 'Catatan tidak boleh mengandung karakter < atau >.';
    }
    return null;
  }
}

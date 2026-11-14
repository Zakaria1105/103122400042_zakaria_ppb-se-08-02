class CalculationModel {
  final double angkaPertama;
  final double angkaKedua;
  final String operasi;
  final double hasil;

  CalculationModel({
    required this.angkaPertama,
    required this.angkaKedua,
    required this.operasi,
    required this.hasil,
  });

  String get tampilanRiwayat {
    return '$angkaPertama $operasi $angkaKedua = $hasil';
  }

  String get namaOperasi {
    switch (operasi) {
      case '+':
        return 'penjumlahan';
      case '-':
        return 'pengurangan';
      case '×':
        return 'perkalian';
      case '÷':
        return 'pembagian';
      default:
        return 'perhitungan';
    }
  }

  String get keterangan {
    return 'Hasil $namaOperasi antara $angkaPertama dan $angkaKedua adalah $hasil';
  }
}
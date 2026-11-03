extension FormatKecepatan on int {
  String get kmPerJam => "$this km/jam";
}

abstract class BisaDiservis {
  void servis();
}

mixin GPS {
  void tampilkanLokasi() {
    print("Menampilkan lokasi kendaraan");
  }
}

class Kendaraan {
  String nama;
  int kecepatan;

  Kendaraan(this.nama, this.kecepatan);

  void info() {
    print("kendaraan $nama Bergerak.");
  }
}

class Mobil extends Kendaraan with GPS implements BisaDiservis {
  String nomorPolisi;
  String? namaPemilik;
  int tahunPembuatan;
  late String nomorMesin;

  // Constructor
  Mobil({
    required String nama, 
    required this.nomorPolisi,
    this.namaPemilik,
    required this.tahunPembuatan, 
    int kecepatan = 0,
  }) : super(nama, kecepatan);

  @override
  void servis() {
    print("Mobil $nama (Nopol: $nomorPolisi) sedang diservis");
  }

  void bergerak() {
    print("Mobil $nama melaju dengan kecepatan ${kecepatan.kmPerJam}");
  }
}
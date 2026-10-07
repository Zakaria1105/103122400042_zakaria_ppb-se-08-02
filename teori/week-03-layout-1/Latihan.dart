extension FormatKecepatan on int {
  String get kmPerjam => "$this km/jam";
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
  }

  Mobil({
    required string nama,
    required this.nomorPolisi,
    this.namaPemilik,
    this.tahunProduksi,
    int Kecepatan = 0,
  }) : super(nama, kecepatan);

  @override
  void servis() {
    print("Mobil $nama (Nopol: $nomorPolisi) sedang diservis");
  }

  @override
  void bergerak() {
    print("Mobil $nama melaju dengan kecepatan ${kecepatan.kmPerjam}");
  }

  void registrasiMesin(String nomor) {
    nomorMesin = nomor;
    print("✅ Mesin dengan nomor $nomorMesin berhasil diregistrasi.");
  }

  void tampilkanInformasi() {
    print("-- DATA MOBIL ---");
    print("Nama           : $nama");
    print("Nomor Polisi   : $nomorPolisi");
    print("Nama Pemilik   : ${namaPemilik ?? 'Belum Terdaftar'}");
    print("Tahun Produksi : ${tahunProduksi ?? 'Tidak Diketahui'}");
    try {
      print("Nomor Mesin    : $nomorMesin");
    } catch (e) {
      print("Nomor Mesin    : Belum Diregistrasi!");
    }
  }

      void daftarKendaraan({
        required String nama, 
        required String nomorPolisi, 
        String? pemilik, 
        String warna = 'Hitam', 
        int kecepatan = 0       
      }) {
        print("📋 Kendaraan Didaftarkan:");
        print("   - $nama ($warna)");
        print("   - Nopol: $nomorPolisi | Pemilik: ${pemilik ?? '-'} | Speed: ${kecepatan.kmPerJam}\n");
      }
    }

    void main() {
  print("=== SIMULASI SISTEM KENDARAAN ===\n");

  Mobil mobilSaya = Mobil(
    nama: "Toyota Avanza",
    nomorPolisi: "R 1234 AB",
    namaPemilik: "Zakaria", 
    kecepatan: 80,
  );

  mobilSaya.tampilkanInformasi();
  
  mobilSaya.registrasiMesin("ENG-AVZ-998877");
  
  mobilSaya.bergerak();
  
  mobilSaya.servis();
  
  mobilSaya.tampilkanLokasi();

  print("\n=== DEMO FUNCTION PARAMETER ===");
  mobilSaya.daftarKendaraan(
    nama: "Honda Brio", 
    nomorPolisi: "R 5555 XY", 
  );
  
  mobilSaya.daftarKendaraan(
    nama: "Mitsubishi Pajero", 
    nomorPolisi: "B 1 RI", 
    pemilik: "Steven",
    warna: "Putih",
    kecepatan: 120,
  );
}

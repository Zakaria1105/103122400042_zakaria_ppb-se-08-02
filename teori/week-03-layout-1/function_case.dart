void sayHello(String name) {
  print("Selamar datang di kelas Peograman Perangkat Bergerak, $name");
}

double sum(dynamic a, dynamic b) {
  return a + b;
}

double multiply(dynamic a, dynamic b) => a * b;
void main() {
  sayHello("08-02");
  print(sum(10, 20.5));
  print(multiply(10, 20.5));

  String name, alamat, email, nohp, kelas, nim;
  int id;
  String? asalSekolah = null;

  print(asalSekolah ?? "Asal sekolah tidak diketahui");
}
void main() {
  cariPosisi(2);
  cariPosisi(11);
  
  print('');
  hitungKpk(12, 8);
  hitungKpk(15, 20);

  print('');
  hitungFpb(48, 18);
  hitungFpb(27, 18);
}

void cariPosisi(int target) {
  List<List<int>> list = [
    List.generate(3, (i) => 5 * (i + 1)),         
    List.generate(4, (i) => 2 * (i + 1)),         
    List.generate(5, (i) => (i + 1) * (i + 1)),     
    List.generate(6, (i) => i + 3),               
  ];

  print('Isi List:');
  for (var row in list) {
    print(row.join(' '));
  }
  print('Bilangan yang dicari: $target');

  for (int i = 0; i < list.length; i++) {
    for (int j = 0; j < list[i].length; j++) {
      if (list[i][j] == target) {
        print('$target berada di:\nbaris ${i + 1} kolom ${j + 1}');
        return;
      }
    }
  }
  print('$target tidak ditemukan di dalam List.\n');
}

int fpb(int a, int b) => b == 0 ? a : fpb(b, a % b);

void hitungKpk(int a, int b) {
  print('Bilangan 1: $a\nBilangan 2: $b');
  int hasilKpk = (a * b) ~/ fpb(a, b);
  print('KPK $a dan $b = $hasilKpk');
}

void hitungFpb(int a, int b) {
  print('Bilangan 1: $a\nBilangan 2: $b');
  int hasilFpb = fpb(a, b);
  print('FPB $a dan $b = $hasilFpb');
}
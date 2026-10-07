import 'dart:math';

void main() {
  generateMatrix(3, 2);
}

void generateMatrix(int a, int b) {
  print('A: $a');
  print('B: $b');
  
  List<List<int>> matrix = List.generate(a, (i) => List.generate(b, (j) => Random().nextInt(9) + 1));
  
  print('Matriks A x B \nIsi matriks:');
  for (var row in matrix) {
    print(row.join(' '));
  }
  
  print('Hasil transpose:');
  for (int j = 0; j < b; j++) {
    List<int> transRow = [];
    for (int i = 0; i < a; i++) {
      transRow.add(matrix[i][j]);
    }
    print(transRow.join(' '));
  }
}
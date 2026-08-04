import 'dart:io';

// fungsi menghitung Sloane
List<int> calculateSloane(int n) {
  List<int> sloaneNums = [];

  // looping menggunakan rumus Sloane n(n+1)/2 + 1, sumber: https://oeis.org/A000124
  for (int i = 0; i <= n - 1; i++) {
    int sloaneNum = (i * (i + 1)) ~/ 2 + 1;
    sloaneNums.add(sloaneNum);
  }

  return sloaneNums;
}

void main() {
  // deklarasi variabel
  List<int> result = [];
  int? n;

  // input pengguna
  stdout.write('input: ');
  n = int.parse(stdin.readLineSync()!);

  result = calculateSloane(n);

  // looping untuk menampilkan hasil
  stdout.write('output: ');
  for (int i = 0; i < result.length; i++) {
    stdout.write(result[i]);
    if (i < result.length - 1) {
      stdout.write('-');
    }
  }
}

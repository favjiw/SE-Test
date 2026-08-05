import 'dart:io';

void main() {
  // deklarasi variabel
  String? inputNumber;
  List<bool> pasanganPalindrome = [];
  int? minChanges;
  bool? isPalindrome;

  stdout.write('Enter a number: ');
  inputNumber = stdin.readLineSync();

  if (inputNumber == null || int.tryParse(inputNumber) == null) {
    print(-1);
    return;
  }

  pasanganPalindrome = checkPairs(inputNumber, 0, inputNumber.length - 1, []);
  print('List palindrome: $pasanganPalindrome');

  // Menghitung berapa banyak false
  minChanges = countFalse(pasanganPalindrome, 0);
  print('need min $minChanges changes');

  // Jika list tidak mengandung nilai false sama sekali, maka angka tersebut adalah palindrome
  isPalindrome = minChanges == 0;
  print('is Palindrome? $isPalindrome');
}

// Rekursif untuk memeriksa pasangan awal dan akhir dari string, dan mengembalikan list boolean yang menunjukkan apakah pasangan tersebut sama atau tidak
List<bool> checkPairs(String str, int start, int end, List<bool> results) {
  if (start >= end) {
    return results;
  }

  bool isMatch = str[start] == str[end];
  results.add(isMatch);

  return checkPairs(str, start + 1, end - 1, results);
}

// Rekursif untuk menghitung jumlah false
int countFalse(List<bool> list, int index) {
  if (index >= list.length) {
    return 0;
  }

  // Hitung 1 jika nilainya false, 0 jika true
  int isFalse = list[index] == false ? 1 : 0;

  return isFalse + countFalse(list, index + 1);
}

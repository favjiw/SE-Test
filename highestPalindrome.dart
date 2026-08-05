import 'dart:io';

void main() {
  // deklarasi variabel
  String? inputNumber;
  String? inputK;
  List<bool> pasanganPalindrome = [];
  int? minChanges;

  stdout.write('Enter a number: ');
  inputNumber = stdin.readLineSync();

  // validasi input
  if (inputNumber == null || int.tryParse(inputNumber) == null) {
    print(-1);
    return;
  }

  // input k
  stdout.write('Enter k (max changes): ');
  inputK = stdin.readLineSync();

  if (inputK == null || int.tryParse(inputK) == null) {
    print(-1);
    return;
  }

  int k = int.parse(inputK);

  pasanganPalindrome = checkPairs(inputNumber, 0, inputNumber.length - 1, []);
  print('List palindrome: $pasanganPalindrome');

  // hitung berapa banyak false
  minChanges = countFalse(pasanganPalindrome, 0);

  // cek apakah bisa diubah ke palindrome dengan banyak k
  if (minChanges > k || k < 0) {
    print('Output: -1');
    return;
  }

  // konversi string ke List<String> secara rekursif
  List<String> chars = stringToList(inputNumber, 0, []);

  // Highest Palindrome
  maximizePalindrome(chars, 0, chars.length - 1, k, minChanges);

  // list to string
  String result = listToString(chars, 0, '');
  print('Highest Palindrome Output: $result');
}

// Rekursif untuk memeriksa pasangan awal dan akhir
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

  int isFalse = list[index] == false ? 1 : 0;
  return isFalse + countFalse(list, index + 1);
}

// Rekursif untuk mengubah String menjadi List<String>
List<String> stringToList(String str, int index, List<String> results) {
  if (index >= str.length) {
    return results;
  }
  results.add(str[index]);
  return stringToList(str, index + 1, results);
}

// Rekursif untuk mengubah List<String> menjadi String
String listToString(List<String> list, int index, String result) {
  if (index >= list.length) {
    return result;
  }
  return listToString(list, index + 1, result + list[index]);
}

// Rekursif untuk mendistribusikan k dan membentuk Highest Palindrome
void maximizePalindrome(
  List<String> chars,
  int left,
  int right,
  int k,
  int minChanges,
) {
  if (left > right) {
    return;
  }

  // Jika index kiri dan kanan bertemu di tengah (untuk panjang string ganjil)
  if (left == right) {
    if (k > 0) {
      chars[left] = '9';
    }
    return;
  }

  if (chars[left] != chars[right]) {
    // Jika karakter berbeda, butuh setidaknya 1 perubahan
    if (k - 1 > minChanges - 1 && chars[left] != '9' && chars[right] != '9') {
      // Jika k cukup, paksa keduanya menjadi 9
      chars[left] = '9';
      chars[right] = '9';
      maximizePalindrome(chars, left + 1, right - 1, k - 2, minChanges - 1);
    } else {
      // Jika k tidak cukup, ambil angka terbesar
      String maxChar = chars[left].compareTo(chars[right]) > 0
          ? chars[left]
          : chars[right];
      chars[left] = maxChar;
      chars[right] = maxChar;
      maximizePalindrome(chars, left + 1, right - 1, k - 1, minChanges - 1);
    }
  } else {
    // Jika karakter sudah sama
    if (k - 2 >= minChanges && chars[left] != '9') {
      // Jika punya k ekstra, maksimalkan menjadi 9
      chars[left] = '9';
      chars[right] = '9';
      maximizePalindrome(chars, left + 1, right - 1, k - 2, minChanges);
    } else {
      // Lewati, tidak ada perubahan
      maximizePalindrome(chars, left + 1, right - 1, k, minChanges);
    }
  }
}

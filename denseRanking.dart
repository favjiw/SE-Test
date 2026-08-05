import 'dart:io';

// fungsi untuk menghitung peringkat berdasarkan skor pemain dan skor percobaan
List<int> calculateRanks(List<int> playerScores, List<int> gitsScores) {
  // deklarasi variabel
  List<int> cleanedScores = [];
  List<int> ranks = [];
  int? rank;
  int? temp;

  // mengurutkan skor pemain secara descending
  for (int i = 0; i < playerScores.length; i++) {
    for (int j = i + 1; j < playerScores.length; j++) {
      if (playerScores[i] < playerScores[j]) {
        temp = playerScores[i];
        playerScores[i] = playerScores[j];
        playerScores[j] = temp;
      }
    }
  }
  print("Player Scores   : $playerScores");

  // menghapus skor yang duplikat (sebagai pembanding)
  for (int i = 0; i < playerScores.length; i++) {
    if (!cleanedScores.contains(playerScores[i])) {
      cleanedScores.add(playerScores[i]);
    }
  }

  // menentukan peringkat untuk setiap skor gits
  for (int i = 0; i < gitsScores.length; i++) {
    rank = 0;
    // jika cleanedScores kosong, otomatis peringkat 1
    if (cleanedScores.isEmpty) {
      rank = 1;
    } else {
      for (int j = 0; j < cleanedScores.length; j++) {
        if (gitsScores[i] >= cleanedScores[j]) {
          rank = j + 1;
          break;
        } else {
          rank = j + 2;
        }
      }
    }
    ranks.add(rank!);
  }

  return ranks;
}

void main() {
  // deklarasi variabel
  List<int> playerScores = [];
  List<int> gitsScores = [];
  List<int> finalRanks = [];

  // input untuk skor pemain (playerScores)
  stdout.write('many players: ');
  int manyPlayers = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < manyPlayers; i++) {
    stdout.write('score player ${i + 1}: ');
    int score = int.parse(stdin.readLineSync()!);
    playerScores.add(score);
  }

  // input untuk skor uji coba (gitsScores)
  stdout.write('gits trial: ');
  int gitsTrial = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < gitsTrial; i++) {
    stdout.write('score gits ${i + 1}: ');
    int score = int.parse(stdin.readLineSync()!);
    gitsScores.add(score);
  }

  finalRanks = calculateRanks(playerScores, gitsScores);
  print("Gits Scores     : $gitsScores");
  print("Final Gits Ranks: $finalRanks");
}

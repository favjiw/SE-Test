import 'dart:io';

void main() {
  String? inputNumber;

  stdout.write('Enter a number: ');
  inputNumber = stdin.readLineSync();

  // check if not null and not integer, output -1
  if (inputNumber != null && int.tryParse(inputNumber) == null) {
    print(-1);
    return;
  }
}

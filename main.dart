import 'dart:io';

bool isPrime(int number) {
  if (number < 2) return false;
  for (int i = 2; i <= number ~/ 2; i++) {
    if (number % i == 0) return false;
  }
  return true;
}

void main() {
  print("Masukkan bilangan: ");
  String? inputStr = stdin.readLineSync();

  if (inputStr != null && int.tryParse(inputStr) != null) {
    int input = int.parse(inputStr);
    if (isPrime(input)) {
      print("$input adalah bilangan prima.");
    } else {
      print("$input bukan bilangan prima.");
    }
  } else {
    print("Input tidak valid. Harap masukkan angka.");
  }
}
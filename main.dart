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
  int? input = int.tryParse(stdin.readLineSync()!);

  if (input != null) {
    if (isPrime(input)) {
      print("$input adalah bilangan prima.");
    } else {
      print("$input bukan bilangan prima.");
    }
  } else {
    print("Input tidak valid.");
  }
}
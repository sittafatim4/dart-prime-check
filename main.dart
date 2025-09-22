import 'dart:io';
import 'dart:math';

bool isPrime(int number) {
  if (number < 2) return false;
  int sqrtNum = sqrt(number).toInt();
  for (int i = 2; i <= sqrtNum; i++) {
    if (number % i == 0) return false;
  }
  return true;
}

void main() {
  print("Selamat datang di program cek bilangan prima!");
  print("Masukkan bilangan: ");

  String? inputStr = stdin.readLineSync();
  if (inputStr != null && int.tryParse(inputStr) != null) {
    int input = int.parse(inputStr);
    if (isPrime(input)) {
      print("Hore! $input adalah bilangan prima.");  // <-- output ramah
    } else {
      print("Oops! $input bukan bilangan prima.");  // <-- output ramah
    }
  } else {
    print("Input tidak valid. Harap masukkan angka."); // <-- output ramah
  }
}
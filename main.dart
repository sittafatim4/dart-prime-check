import 'dart:io';

void main() {
  print("Masukkan bilangan: ");
  int? input = int.tryParse(stdin.readLineSync()!);

  if (input != null) {
    print("Kamu memasukkan: $input");
  } else {
    print("Input tidak valid.");
  }
}
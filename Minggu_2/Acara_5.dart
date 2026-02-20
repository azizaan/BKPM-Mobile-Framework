// Percobaan A
// void main(){
//   print("Hello World");
// }

// Percobaan B
// void main() {
//   var nama = "Budi";
//   var umur = 20;
//   var tinggi = 170.5;
//   var isStudent = true;

//   print("Nama : $nama");
//   print("Umur : $umur");
//   print("Tinggi : $tinggi");
//   print("Mahasiswa : $isStudent");
// }

// Percobaan C
// void main() {
//   var a = 15;
//   var b = 4;

//   print("a + b = ${a + b}");
//   print("a - b = ${a - b}");
//   print("a * b = ${a * b}");
//   print("a / b = ${a / b}");
//   print("a % b = ${a % b}");
//   print("a > b = ${a > b}");
//   print("a < b = ${a < b}");
//   print("a == b = ${a == b}");
// }

// Tugas Project Terintegrasi
import 'dart:io';

void main() {
  print("=== Data Diri ===");

  print("Masukkan Nama:");
  String? inputnama = stdin.readLineSync();
  print("Masukkan Tahun Lahir:");
  int tahunLahir = int.parse(stdin.readLineSync()!);
  print("Masukkan Tinggi (cm):");
  double tinggi = double.parse(stdin.readLineSync()!);
  int tahunSekarang = DateTime.now().year;
  int umur = tahunSekarang - tahunLahir;
  String status;
  if (umur >= 17) {
    status = "Dewasa";
  } else {
    status = "Belum Dewasa";
  }

  print("\n=== Data Diri ===");
  print("Nama   : $inputnama");
  print("Tahun Lahir : $tahunLahir");
  print("Umur   : $umur tahun");
  print("Tinggi : $tinggi cm");
  print("Status : $status");
}

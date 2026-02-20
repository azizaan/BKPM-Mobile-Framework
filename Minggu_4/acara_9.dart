// Function Tanpa Return dan Parameter
// void main(){
//   tampilkan();
// }

// tampilkan(){
//   print("Hello Peserta Bootcamp");
// }

// Function with Return 
// void main(){
//   print(munculkanAngka());
// }

// munculkanAngka(){
//   print("tes");
//   return 2;
// }

// Function Dengan Parameter
// void main(){
//   var angka1 = 6;
//   print(KalikanDua(angka1));
// }

// KalikanDua(int angka){
//   return angka * 2;
// }

// Function dengan Multiple Parameter dan nilai default
// void main() {
// tampilkanAngka(5);
// }

// tampilkanAngka(n1, {n2 = 45}) {
//   print(n1);
//   print(n2);
// }

// Anonymous Function
// void main() {
//   var functionPerkalian = (int angka1, int angka2) {
//     return angka1 * angka2;
//   };
//   print(functionPerkalian(5, 6));
// }

// Project terintegrasi Function

// import 'dart:io';

// double tambah(double a, double b) {
//   return a + b;
// }

// double kurang(double a, double b) {
//   return a - b;
// }

// double kali(double a, double b) {
//   return a * b;
// }

// double bagi(double a, double b) {
//   if (b == 0) {
//     throw Exception("Tidak bisa dibagi dengan nol!");
//   }
//   return a / b;
// }

// void main() {
//   print("=== KALKULATOR SEDERHANA ===");

//   stdout.write("Masukkan angka pertama: ");
//   double a = double.parse(stdin.readLineSync()!);

//   stdout.write("Masukkan operator (+, -, *, /): ");
//   String op = stdin.readLineSync()!;

//   stdout.write("Masukkan angka kedua: ");
//   double b = double.parse(stdin.readLineSync()!);

//   try {
//     double hasil;

//     if (op == "+") {
//       hasil = tambah(a, b);
//     } else if (op == "-") {
//       hasil = kurang(a, b);
//     } else if (op == "*") {
//       hasil = kali(a, b);
//     } else if (op == "/") {
//       hasil = bagi(a, b);
//     } else {
//       print("Operator tidak valid!");
//       return;
//     }

//     print("Hasil: $hasil");

//   } catch (e) {
//     print("Terjadi kesalahan: $e");
//   }
// }

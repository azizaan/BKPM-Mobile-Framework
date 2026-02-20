// Operator Ternary
// void main() {
//   var nilai = 65;
//   var hasil = (nilai >= 70) ? "Lulus" : "Tidak Lulus";
//   print("Hasil: $hasil");
// }

// If-Else dan Else-If
// void main() {
//   var skor = 70;

//   if (skor >= 90) {
//     print("Grade: A");
//   } else if (skor >= 80) {
//     print("Grade: B");
//   } else if (skor > 70) {
//     print("Grade: C");
//   } else {
//     print("Grade: D");
//   }
// }

// Nested Conditional
// void main(){
//   var cuaca = "Hujan";
//   var membawaPayung = false;
  
//   if (cuaca == "Hujan") {
//     if (membawaPayung) {
//       print("Bisa berangkat");
//     } else {
//       print("Tunggu hujan reda");
//     }
//   } else {
//     print("Langsung berangkat");
//   }
// }

// Switch Case
// void main() {
//   var hari = 1.5;

//   switch (hari) {
//     case 1:
//       print("Senin");
//       break;
//     case 2:
//       print("Selasa");
//       break;
//     case 3:
//       print("Rabu");
//       break;
//     default:
//       print("Hari tidak valid");
//   }
// }


// Tugas Kalkulator Sederhana

import 'dart:io';
void main() {
  print("KALKULATOR SEDERHANA");

  print("Masukkan bilangan pertama:");
  double angka1 = double.parse(stdin.readLineSync()!);

  print("Masukkan bilangan kedua:");
  double angka2 = double.parse(stdin.readLineSync()!);

  print("Masukkan operator (+, -, *, /):");
  String operator = stdin.readLineSync()!;

  double hasil;

  switch (operator) {
    case "+":
      hasil = angka1 + angka2;
      print("Hasil: $angka1 + $angka2 = $hasil");
      break;

    case "-":
      hasil = angka1 - angka2;
      print("Hasil: $angka1 - $angka2 = $hasil");
      break;

    case "*":
      hasil = angka1 * angka2;
      print("Hasil: $angka1 * $angka2 = $hasil");
      break;

    case "/":
      if (angka2 == 0) {
        print("Error: tidak bisa dibagi nol");
      } else {
        hasil = angka1 / angka2;
        print("Hasil: $angka1 / $angka2 = $hasil");
      }
      break;

    default:
      print("Error: Operator tidak valid!");
  }
}

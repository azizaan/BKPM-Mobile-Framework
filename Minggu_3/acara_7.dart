// While Loop
// void main(){
//   var i = 1;
//   while(i <= 5){
//     print("Iterasi ke-$i");
//     i++;
//   }
// }

// for Loop
// void main() {
//   for (var i = 1; i <= 5; i++) {
//     print("Angka : $i");
//   }
// }

// void main() {
//   for (var i = 5; i >= 1; i--) {
//     print("Angka : $i");
//   }
// }

// Do-while Loop
// void main() {
//   var i = 1;
//   do{
//     print("Nilai i: $i");
//     i++;
//   } while (i <= 3);
// }

// Loop dengan break dan continue
// void main() {
//   for (var i = 1; i <= 10; i++) {
//     if (i == 5) break;
//     if (i % 2 == 0) continue;
//     print("Angka ganjil: $i");
//   }
// }

// Project Terintegrasi tanpa warna
void main() {
  for (int i = 1; i <= 10; i++) {       
    for (int j = 1; j <= 10; j++) {     
      int hasil = i * j;
      print("$i x $j = $hasil");
    }
    print(""); 
  }
}

// Project Terintegrasi dengan warna
// import 'dart:io';

// void main() {
//   for (int i = 1; i <= 10; i++) {        // loop baris
//     for (int j = 1; j <= 10; j++) {      // loop kolom
//       int hasil = i * j;

//       // Warna hasil: genap = hijau, ganjil = merah
//       String warna;
//       if (hasil % 2 == 0) {
//         warna = '\x1B[32m'; // hijau
//       } else {
//         warna = '\x1B[31m'; // merah
//       }

//       String reset = '\x1B[0m';

//       print("$i x $j = $warna$hasil$reset");
//     }
//     print(""); // baris kosong setiap ganti angka
//   }
// }

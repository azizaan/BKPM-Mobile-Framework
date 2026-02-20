// Operator Ternary
// import 'dart:io';

// void main() {
//   print("Apakah anda ingin menginstall aplikasi? (Y/T): ");
//   String? jawaban = stdin.readLineSync();

//   String hasil = (jawaban == "Y")
//       ? "anda akan menginstall aplikasi dart"
//       : (jawaban == "T")
//           ? "aborted"
//           : "Input tidak valid";

//   print(hasil);
// }

// If-else if dan else
// import 'dart:io';

// void main() {
//   print("Masukkan nama:");
//   String nama = stdin.readLineSync()!;

//   if (nama == "") {
//     print("Nama harus diisi!");
//     return;
//   }

//   print("Masukkan peran (Penyihir / Guard / Werewolf):");
//   String peran = stdin.readLineSync()!;

//   if (peran == "") {
//     print("Halo $nama, Pilih peranmu untuk memulai game!");
//   } 
//   else if (peran == "Penyihir") {
//     print("Selamat datang di Dunia Werewolf, $nama");
//     print("Halo Penyihir $nama, kamu dapat melihat siapa yang menjadi werewolf!");
//   } 
//   else if (peran == "Guard") {
//     print("Selamat datang di Dunia Werewolf, $nama");
//     print("Halo Guard $nama, kamu akan membantu melindungi temanmu dari serangan werewolf.");
//   } 
//   else if (peran == "Werewolf") {
//     print("Selamat datang di Dunia Werewolf, $nama");
//     print("Halo Werewolf $nama, Kamu akan memakan mangsa setiap malam!");
//   }
// }

// Switch case - Quotes Harian
// import 'dart:io';

// void main() {
//   print("Masukkan hari (Senin / Selasa / Rabu / Kamis / Jumat / Sabtu / Minggu):");
//   String hari = stdin.readLineSync()!;

//   switch (hari) {
//     case "Senin":
//       print("Segala sesuatu memiliki kesudahan, yang sudah berakhir biarlah berlalu dan yakinlah semua akan baik-baik saja.");
//       break;
//     case "Selasa":
//       print("Setiap detik sangatlah berharga karena waktu mengetahui banyak hal, termasuk rahasia hati.");
//       break;
//     case "Rabu":
//       print("Jika kamu tak menemukan buku yang kamu cari di rak, maka tulislah sendiri.");
//       break;
//     case "Kamis":
//       print("Jika hatimu banyak merasakan sakit, maka belajarlah dari rasa sakit itu untuk tidak memberikan rasa sakit pada orang lain.");
//       break;
//     case "Jumat":
//       print("Hidup tak selamanya tentang pacar.");
//       break;
//     case "Sabtu":
//       print("Rumah bukan hanya sebuah tempat, tetapi itu adalah perasaan.");
//       break;
//     case "Minggu":
//       print("Hanya seseorang yang takut yang bisa bertindak berani. Tanpa rasa takut itu tidak ada apapun yang bisa disebut berani.");
//       break;
//     default:
//       print("Hari tidak valid.");
//   }
// }

// Switch case - Format Tanggal
// void main() {
//   var tanggal = 17;   
//   var bulan = 8;     
//   var tahun = 1945;  

//   String namaBulan = "";

//   switch (bulan) {
//     case 1:
//       namaBulan = "Januari";
//       break;
//     case 2:
//       namaBulan = "Februari";
//       break;
//     case 3:
//       namaBulan = "Maret";
//       break;
//     case 4:
//       namaBulan = "April";
//       break;
//     case 5:
//       namaBulan = "Mei";
//       break;
//     case 6:
//       namaBulan = "Juni";
//       break;
//     case 7:
//       namaBulan = "Juli";
//       break;
//     case 8:
//       namaBulan = "Agustus";
//       break;
//     case 9:
//       namaBulan = "September";
//       break;
//     case 10:
//       namaBulan = "Oktober";
//       break;
//     case 11:
//       namaBulan = "November";
//       break;
//     case 12:
//       namaBulan = "Desember";
//       break;
//   }

//   print("$tanggal $namaBulan $tahun");
// }

// Looping While - I love Coding
// void main() {
//   print("LOOPING PERTAMA");

//   int i = 2;
//   while (i <= 20) {
//     print("$i - I love coding");
//     i += 2;
//   }

//   print("LOOPING KEDUA");

//   int j = 20;
//   while (j >= 2) {
//     print("$j - I will become a mobile developer");
//     j -= 2;
//   }
// }

// Looping For - Santai/Berkualitas
// void main() {
//   for (int i = 1; i <= 20; i++) {
//     if (i % 3 == 0 && i % 2 == 1) {
//       print("$i - I Love Coding");
//     } 
//     else if (i % 2 == 0) {
//       print("$i - Berkualitas");
//     } 
//     else {
//       print("$i - Santai");
//     }
//   }
// }

// Persegi Panjang
// void main() {
//   for (int i = 1; i <= 4; i++) {      
//     String baris = "";
//     for (int j = 1; j <= 8; j++) {   
//       baris += "#";
//     }
//     print(baris);
//   }
// }

// Tangga #
// void main() {
//   int tinggi = 7;

//   for (int i = 1; i <= tinggi; i++) {
//     String baris = "";
//     for (int j = 1; j <= i; j++) {
//       baris += "#";
//     }
//     print(baris);
//   }
// }

// Program Kasir Sederhana

import 'dart:io';

void main() {
  print("=== PROGRAM KASIR SEDERHANA ===");
  print("Daftar Barang:");
  print("1. Buku      - Rp10.000");
  print("2. Pulpen    - Rp5.000");
  print("3. Penghapus - Rp3.000");

  print("\nPilih nomor barang:");
  int pilihan = int.parse(stdin.readLineSync()!);

  double harga = 0;
  String namaBarang = "";

  // Validasi barang dulu
  switch (pilihan) {
    case 1:
      harga = 10000;
      namaBarang = "Buku";
      break;
    case 2:
      harga = 5000;
      namaBarang = "Pulpen";
      break;
    case 3:
      harga = 3000;
      namaBarang = "Penghapus";
      break;
    default:
      print("Barang tidak tersedia");
      return; // hentikan program, tidak minta jumlah
  }

  // Baru minta jumlah jika barang valid
  print("Masukkan jumlah barang:");
  int jumlah = int.parse(stdin.readLineSync()!);

  double total = harga * jumlah;

  double diskon = 0;
  if (jumlah >= 5) {
    diskon = total * 0.10;
  }

  double bayar = total - diskon;

  print("\n=== STRUK PEMBAYARAN ===");
  print("Barang  : $namaBarang");
  print("Harga   : Rp$harga");
  print("Jumlah  : $jumlah");
  print("Total   : Rp$total");
  print("Diskon  : Rp$diskon");
  print("Bayar   : Rp$bayar");
  print("=======================");
}

// Synchronous vs Asynchronous

// import 'dart:async';

// void main() {
//   print("Saya dijalankan pertama");
//   var timer = Timer(Duration(seconds: 3), () => print("Saya dijalankan setelah 3 detik"));
//   print("Saya dijalankan kedua");
// }

// Future dan delayed

// void main(){
//   fecthUserOrder();
//   print('Ambil Datanya');
// }

// Future<void> fecthUserOrder() {
//   return Future.delayed(Duration(seconds: 2), () => print("Selamat Datang di Peserta bootcamp flutter"));
// }

// async dan await

// Future<String> createOrderMessage() async {
//   var order = await fetchUserOrder();
//   return 'Your order is : $order';
// }
// Future<String> fetchUserOrder() {
//   return Future.delayed(Duration(seconds: 2), () => 'Large Latte');
// }
// Future<void> main() async {
//   print('Fetching user order...');
//   print(await createOrderMessage());
//   }

// Eror Handling dengan try-catch

// Future<void> printOrderMessage() async {
//   try {
//     var order = await fetchUserOrder();
//     print('Awaiting user order...');
//     print(order);
//   } catch (err) {
//     print('Caught error: $err');
//   }
// }
// Future<String> fetchUserOrder() {
//   var str = Future.delayed(Duration(seconds: 4), () => throw 'Cannot locate user order');
//   return str;
// }
// Future<void> main() async {
//   await printOrderMessage();
// }

// Project terintegrasi 

import 'dart:async';

Future<List<String>> fetchMahasiswa(bool isSuccess) async {
  await Future.delayed(Duration(seconds: 3));

  if (isSuccess) {
    return ["Aziz", "Budi", "Citra", "Dewi"];
  } else {
    throw Exception("Gagal mengambil data dari server!");
  }
}

Future<void> main() async {
  print("Loading...");

  try {
    var data = await fetchMahasiswa(true); 
    print("Data Mahasiswa:");
    for (var nama in data) {
      print("- $nama");
    }
  } catch (e) {
    print("Error: $e");
  }
}

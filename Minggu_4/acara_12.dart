// Future delayed tanpa async-await

// void main() {
//   print("Life");
//   Future.delayed(Duration(seconds: 2), () => print("is"));
//   print("never flat");
// }

// code perbaikan dari yang atas
// Future<void> main() async {
//   print("Life");
//   await Future.delayed(Duration(seconds: 2), () => print("is"));
//   print("never flat");
// }

// async-await dengan mutiple delays

// Future<void> main() async {
//   print("Ready. sing");

//   await line1();
//   await line2();
//   await line3();
//   await line4();
// }

// Future<void> line1() async {
//   await Future.delayed(Duration(seconds: 5));
//   print("Pernahkan kau merasa");
// }

// Future<void> line2() async {
//   await Future.delayed(Duration(seconds: 3));
//   print("Pernahkan kau merasa ..................");
// }

// Future<void> line3() async {
//   await Future.delayed(Duration(seconds: 2));
//   print("Pernahkan kau merasa");
// }

// Future<void> line4() async {
//   await Future.delayed(Duration(seconds: 1));
//   print("Hatimu hampa pernahkah kau merasa hatimu kosong ..............");
// }

// Future dengan return value
// Future<String> fetchUsername() async {
//   await Future.delayed(Duration(seconds: 2));
//   return "John Doe";
// }

// Future<int> fetchUserAge() async {
//   await Future.delayed(Duration(seconds: 1));
//   return 25;
// }

// void main() async {
//   var username = await fetchUsername();
//   var age = await fetchUserAge();
//   print("Username: $username, Age: $age");
// }

// Future.wait untuk parallel execution

// Future<String> task1() async {
//   await Future.delayed(Duration(seconds: 2));
//   return "Task 1 completed";
// }

// Future<String> task2() async {
//   await Future.delayed(Duration(seconds: 3));
//   return "Task 2 completed";
// }

// void main() async {
//   var start = DateTime.now();
//   var results = await Future.wait([task1(), task2()]);
//   var end = DateTime.now();
//   var difference = end.difference(start);
//   print("results: $results");
//   print("Total time: ${difference.inSeconds} seconds");
// }


// project terintegrasi 

import 'dart:async';

Future<void> downloadFile(String name, int seconds) async {
  print("Mulai download $name ...");

  for (int i = 1; i <= seconds; i++) {
    await Future.delayed(Duration(seconds: 1));
    print("$name progress: ${(i / seconds * 100).toInt()}%");
  }

  print("$name selesai diunduh!\n");
}

Future<void> main() async {
  print("=== DOWNLOAD PARALEL ===");
  var startParallel = DateTime.now();

  await Future.wait([
    downloadFile("File A (2s)", 2),
    downloadFile("File B (4s)", 4),
    downloadFile("File C (3s)", 3),
  ]);

  var endParallel = DateTime.now();
  print("Total waktu paralel: ${endParallel.difference(startParallel).inSeconds} detik\n");

  print("=== DOWNLOAD SERIAL ===");
  var startSerial = DateTime.now();

  await downloadFile("File A (2s)", 2);
  await downloadFile("File B (4s)", 4);
  await downloadFile("File C (3s)", 3);

  var endSerial = DateTime.now();
  print("Total waktu serial: ${endSerial.difference(startSerial).inSeconds} detik");
}

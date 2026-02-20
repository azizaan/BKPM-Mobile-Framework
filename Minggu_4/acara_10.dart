// Membuat Class dan Object
// class Dadu{

// }
// void main(){
//   Dadu dd = new Dadu();
//   print(dd);
// }

// Enkapsulasi (private attribute)
// class Lingkaran {
//   double _jariJari;

//   Lingkaran(this._jariJari);

//   double get Luas => 3.14 * _jariJari * _jariJari;
  

//   set jariJari(double value) {
//     if (value > 0) {
//       _jariJari = value - 1;
//     } else {
//       _jariJari = value;
//     }
//   }
// }

// void main(){
//   var lingkaran = Lingkaran(7);
//   print(lingkaran.Luas);
// }

// inheritance
// class Titan{
//   int _powerpoint = 0;
  
//   int get powerpoint => _powerpoint < 5 ? 5 : _powerpoint;
//   set powerpoint(int value) => _powerpoint = value;
// }

// class ArmorTitan extends Titan{
//   String terjang() => "dush.... dush....";
// }

// void main(){
//   var armorTitan = ArmorTitan();
//   armorTitan.powerpoint = 3;
//   print("powerpoint: ${armorTitan.powerpoint}");
//   print(armorTitan.terjang());
// }

// Polymorphism
// class BangunDatar {
//   double luas() => 0;
//   double keliling() => 0;
// }

// class Persegi extends BangunDatar {
//   double sisi;

//   Persegi(this.sisi);

//   @override
//   double luas() => sisi * sisi;

//   @override
//   double keliling() => 4 * sisi;
// }

// void main(){
//   BangunDatar bangunDatar = Persegi(5);
//   print("Luas : ${bangunDatar.luas()}");
//   print("Keliling : ${bangunDatar.keliling()}");
// }

// Constuctor
// class employee {
//   int id;
//   String name;
//   String department;

//   employee(this.id, this.name, this.department);

//   void display() {
//     print("ID: $id, Name: $name, Department: $department");
//   }
// }

// void main() {
//   var emp = employee(1, "Budi", "IT");
//   emp.display();
// }

// Project terigintegrasi 
import 'dart:io';

// CLASS INDUK
class BangunDatar {
  double luas() => 0;
  double keliling() => 0;
}

// CLASS PERSEGI
class Persegi extends BangunDatar {
  double sisi;

  Persegi(this.sisi);

  @override
  double luas() => sisi * sisi;

  @override
  double keliling() => 4 * sisi;
}

// CLASS SEGITIGA
class Segitiga extends BangunDatar {
  double alas;
  double tinggi;
  double sisiA;
  double sisiB;
  double sisiC;

  Segitiga(this.alas, this.tinggi, this.sisiA, this.sisiB, this.sisiC);

  @override
  double luas() => 0.5 * alas * tinggi;

  @override
  double keliling() => sisiA + sisiB + sisiC;
}

// CLASS LINGKARAN
class Lingkaran extends BangunDatar {
  double jariJari;

  Lingkaran(this.jariJari);

  @override
  double luas() => 3.14 * jariJari * jariJari;

  @override
  double keliling() => 2 * 3.14 * jariJari;
}

// MAIN PROGRAM
void main() {
  print("=== PROGRAM HITUNG BANGUN DATAR ===");
  print("1. Persegi");
  print("2. Segitiga");
  print("3. Lingkaran");

  stdout.write("Pilih bangun (1/2/3): ");
  int pilihan = int.parse(stdin.readLineSync()!);

  BangunDatar bangun; // polymorphism

  if (pilihan == 1) {
    stdout.write("Masukkan sisi: ");
    double sisi = double.parse(stdin.readLineSync()!);
    bangun = Persegi(sisi);

  } else if (pilihan == 2) {
    stdout.write("Masukkan alas: ");
    double alas = double.parse(stdin.readLineSync()!);

    stdout.write("Masukkan tinggi: ");
    double tinggi = double.parse(stdin.readLineSync()!);

    stdout.write("Masukkan sisi A: ");
    double a = double.parse(stdin.readLineSync()!);

    stdout.write("Masukkan sisi B: ");
    double b = double.parse(stdin.readLineSync()!);

    stdout.write("Masukkan sisi C: ");
    double c = double.parse(stdin.readLineSync()!);

    bangun = Segitiga(alas, tinggi, a, b, c);

  } else if (pilihan == 3) {
    stdout.write("Masukkan jari-jari: ");
    double r = double.parse(stdin.readLineSync()!);
    bangun = Lingkaran(r);

  } else {
    print("Pilihan tidak valid!");
    return;
  }

  print("Luas: ${bangun.luas()}");
  print("Keliling: ${bangun.keliling()}");
}

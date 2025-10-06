//  B. Code A
//     Nama : Budi
//     NIM : 12345
//     Jurusan : SIKC
//     Nama : Sari
//     NIM : 67890
//     Jurusan : Informatika
//     Code B
//     Nama : Budi
//     NIM : 12345
//     Jurusan : SIKC
//     Nama : Sari
//     NIM : 67890
//     Jurusan : Informatika
//     Kelebihan tanpa Constructor: Fleksibel: bisa isi properti satu per satu, Mudah untuk data opsional
//     Kekurangan tanpa Constucter: Rentan properti lupa diisi, potensi error gede
//     Kelebihan dgn Constructor: Data langsung lengkap saat inisialisas, Lebih ringkas dan jelas, Menghindari properti null.
//     Kekurangan dgn Constucter: Harus isi semua parameter saat buat objek, Kurang fleksibel untuk data opsional
//
//  C. ada di codingan
//
//  D. constructor (Kode B) lebih efisien karena: data konsisten, mengurangi kemungkinan error runtime akibat nilai null, lebih rapih
//
//
//

class Mahasiswa {
  String? nama;
  int? nim;
  String? jurusan;

  void tampilkanData() {
    print("Nama : $nama");
    print("NIM : $nim");
    print("Jurusan : $jurusan");
  }
}

void main() {
  var m1 = Mahasiswa();
  m1.nama = "Budi";
  m1.nim = 12345;
  m1.jurusan = "SIKC";
  m1.tampilkanData();

  var m2 = Mahasiswa();
  m2.nama = "Sari";
  m2.nim = 67890;
  m2.jurusan = "Informatika";
  m2.tampilkanData();
}

class Mahasiswa1 {
  String nama;
  int nim;
  String jurusan;

  Mahasiswa1(this.nama, this.nim, this.jurusan);

  void tampilkanData() {
    print("Nama : $nama");
    print("NIM : $nim");
    print("Jurusan : $jurusan");
  }
}

void main1() {
  var m1 = Mahasiswa1("Budi2", 12345, "SIKC2");
  m1.tampilkanData();

  // Tambahan: Objek m2
  var m2 = Mahasiswa1("Sari2", 67890, "Informatika");
  m2.tampilkanData();
}

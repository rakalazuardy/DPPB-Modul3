class Mobil {
  String merk;
  String warna;
  int kecepatan;

  Mobil(this.merk, this.warna, this.kecepatan);

  void jalan() {
    print("Mobil $merk melaju dengan kecepatan $kecepatan km/jam");
  }

  void ubahKecepatan(int nilai) {
    if (nilai < 0) {
      print("Error: Kecepatan tidak boleh negatif!");
    } else {
      kecepatan = nilai;
      print("Kecepatan mobil $merk diubah menjadi $kecepatan km/jam");
    }
  }

  void berhenti() {
    print("Mobil $merk berhenti");
  }
}

void main() {
  var mobil1 = Mobil("Toyota", "Merah", 100);
  var mobil2 = Mobil("BMW", "Hitam", 120);

  mobil1.jalan();
  mobil1.ubahKecepatan(150);
  mobil1.jalan();
  mobil1.ubahKecepatan(-20);
  mobil1.berhenti();

  mobil2.jalan();
  mobil2.ubahKecepatan(0);
  mobil2.berhenti();
}

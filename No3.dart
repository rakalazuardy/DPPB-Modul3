// 1. definisikan sebuah antarmuka bernama Bottle menggunakan abstract class.
abstract class Bottle {
  void open(); //2. tambahkan metode open() di dalam bottle

  // 4. Factory constructor
  factory Bottle() {
    return CokeBottle();
  }
}

// 3. Implementasi kelas CokeBottle
class CokeBottle implements Bottle {
  @override
  void open() {
    print("Coke bottle is opened");
  }
}

void main() {
  // 5. Buat instance menggunakan factory constructor
  Bottle botol = Bottle();
  botol.open();
}

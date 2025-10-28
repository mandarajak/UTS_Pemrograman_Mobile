abstract class Transportasi { //sbgai template bagi semua transportasi 
  String id, nama;       // Atribut umum
  double _tarifDasar;    // Atribut privat (encapsulation)
  int kapasitas;         // Kapasitas penumpang
  Transportasi(this.id, this.nama, this._tarifDasar, this.kapasitas);
  double get tarifDasar => _tarifDasar; // Getter untuk akses tarif dasar
  double hitungTarif(int j);             // Method abstrak, wajib di-override

  // Menampilkan info transportasi
  void tampilInfo() => print(
      '-- Info Transportasi --\nID : $id\nNama : $nama\nTarif Dasar : $_tarifDasar\nKapasitas : $kapasitas');
}
// == Class Turunan 1: Taksi ===
class Taksi extends Transportasi {
  double jarak; // Atribut tambahan khusus Taksi
  Taksi(String id, String n, double t, int k, this.jarak) : super(id, n, t, k);
  // Override cara menghitung tarif: berdasarkan jarak
  double hitungTarif(int j) => tarifDasar * jarak;
  // Menampilkan info tambahan
  void tampilInfo() {
    super.tampilInfo();
    print('Jarak : $jarak km');
  }
}
// == Class Turunan 2: Bus ==
class Bus extends Transportasi {
  bool wifi; // Atribut tambahan: apakah ada wifi
  Bus(String id, String n, double t, int k, this.wifi) : super(id, n, t, k);
  // Tarif berdasarkan jumlah penumpang + biaya tambahan jika ada wifi
  double hitungTarif(int j) => (tarifDasar * j) + (wifi ? 5000 : 0);

  void tampilInfo() {
    super.tampilInfo();
    print('Ada Wifi : ${wifi ? "Ya" : "Tidak"}');
  }
}
// == Class Turunan 3: Pesawat ==
class Pesawat extends Transportasi {
  String kelas; // Atribut tambahan: kelas penerbangan
  Pesawat(String id, String n, double t, int k, this.kelas) : super(id, n, t, k);
  // Tarif dihitung berdasarkan kelas (Bisnis lebih mahal)
  double hitungTarif(int j) => tarifDasar * j * (kelas == "Bisnis" ? 1.5 : 1.1);
  void tampilInfo() {
    super.tampilInfo();
    print('Kelas : $kelas');
  }
}
// == Class Pemesanan ==
class Pemesanan {
  String id, nama;          // ID dan nama pelanggan
  Transportasi t;           // Objek transportasi yang dipesan
  int jml;                  // Jumlah penumpang
  double total;             // Total tarif
  Pemesanan(this.id, this.nama, this.t, this.jml, this.total);
  // Menampilkan struk pemesanan
  void cetakStruk() => print(
      '\n== STRUK PEMESANAN ==\n'
      'ID Pemesanan : $id\n'
      'Nama Pelanggan : $nama\n'
      'Jenis Transportasi : ${t.nama}\n'
      'Jumlah Penumpang : $jml\n'
      'Total Tarif : Rp ${total.toStringAsFixed(2)}\n');
}
// Membuat pemesanan baru dengan perhitungan tarif otomatis
Pemesanan pesan(Transportasi t, String n, int j, String id) =>
    Pemesanan(id, n, t, j, t.hitungTarif(j));
// Menampilkan semua riwayat pemesanan
void tampil(List<Pemesanan> d) {
  print('\n== RIWAYAT SEMUA PEMESANAN ==');
  for (var p in d) p.cetakStruk();
}

void main() { // Fungsi Utama
  // Membuat objek transportasi
  var t = Taksi("T001", "Taksi BlueBird", 8000, 4, 12.5),
      b = Bus("B001", "Bus TransJakarta", 3000, 40, true),
      p = Pesawat("P001", "Garuda Indonesia", 150000, 150, "Bisnis");
  // Menampilkan info setiap transportasi
  t.tampilInfo();
  b.tampilInfo();
  p.tampilInfo();
  // Membuat daftar pemesanan pelanggan
  tampil([
    pesan(t, "Mahda", 1, "PM001"),
    pesan(b, "Johnny", 3, "PM002"),
    pesan(p, "Diva", 2, "PM003")
    ]);
}
class Mahasiswa {
  // Properties (atribut)
  String nama;
  String nim;
  String jurusan;
  int angkatan;
  String alamat;


  // Constructor
  Mahasiswa({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.angkatan,
    required this.alamat,
  });

  // Method
  void tampilkanData() {
    print("Nama : $nama");
    print("NIM : $nim");
    print("Jurusan : $jurusan");
    print("Angkatan : $angkatan");
    print("Alamat : $alamat");
  }
}

class AsistenDosen extends Mahasiswa {
  String mataKuliah;

  AsistenDosen({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
    required String alamat,
    
    required this.mataKuliah,
  }) : super(
          nama: nama,
          nim: nim,
          jurusan: jurusan,
          angkatan: angkatan,
          alamat: alamat,
        );

  // Override method
  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Asisten MK: $mataKuliah");
  }
}

abstract class Pendaftaran {
  void daftarMatkul(String matkul);
}
class MahasiswaAktif extends Mahasiswa implements Pendaftaran {
  List<String> matkulDiambil = [];
  MahasiswaAktif({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
    required String alamat,
  }) : super(
          nama: nama,
          nim: nim,
          jurusan: jurusan,
          angkatan: angkatan,
          alamat: alamat,
        );

  @override
  void daftarMatkul(String matkul) {
    matkulDiambil.add(matkul);
    print("$nama berhasil daftar mata kuliah $matkul");
  }
}

void main() {
  // Buat objek Mahasiswa
  var mhs = Mahasiswa(
    nama: "Chaerul Umam Maulana",
    nim: "1123150132",
    jurusan: "Teknik Informatika",
    angkatan: 2023,
    alamat: "Tangerang Kota",
  );
  mhs.tampilkanData();

  print("-----");

  // Buat objek AsistenDosen
  var asdos = AsistenDosen(
    nama: "Ketut Gunawan",
    nim: "1224536789",
    jurusan: "Teknik Informatika",
    angkatan: 2023,
    alamat: "Tangerang Kota",
    mataKuliah: "Pemrograman Berorientasi Objek",
  );
  asdos.tampilkanData();

  print("-----");

  // Buat objek MahasiswaAktif
  var mhsAktif = MahasiswaAktif(
    nama: "Chaerul",
    nim: "1123150132",
    jurusan: "Teknik Informatika",
    angkatan: 2023,
    alamat: "Tangerang Kota",
  );
  mhsAktif.tampilkanData();
  mhsAktif.daftarMatkul("Analisis dan Perancangan Sistem");
  mhsAktif.daftarMatkul("Mobile Apps Development");
}

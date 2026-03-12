import 'dart:io';

class Mahasiswa {
  String? nama;
  int? nim;
  String? jurusan;

  Mahasiswa({this.nama, this.nim, this.jurusan});

  void tampilkanData() {
    print("Nama: ${nama ?? 'Belum diisi'}");
    print("NIM: ${nim ?? 'Belum diisi'}");
    print("Jurusan: ${jurusan ?? 'Belum diisi'}");
  }
}

class MahasiswaAktif extends Mahasiswa {
  int? semester;

  MahasiswaAktif({
    String? nama,
    int? nim,
    String? jurusan,
    this.semester
  }) : super(nama: nama, nim: nim, jurusan: jurusan);

  void status() {
    print("$nama adalah mahasiswa aktif semester $semester");
  }
}

class MahasiswaAlumni extends Mahasiswa {
  int? tahunLulus;

  MahasiswaAlumni({
    String? nama,
    int? nim,
    String? jurusan,
    this.tahunLulus
  }) : super(nama: nama, nim: nim, jurusan: jurusan);

  void status() {
    print("$nama adalah mahasiswa alumni tahun $tahunLulus");
  }
}

void main() {

  // Mahasiswa Aktif
  MahasiswaAktif aktif = MahasiswaAktif();

  print("Masukkan Nama Mahasiswa Aktif:");
  aktif.nama = stdin.readLineSync();

  print("Masukkan NIM:");
  aktif.nim = int.tryParse(stdin.readLineSync() ?? '');

  print("Masukkan Jurusan:");
  aktif.jurusan = stdin.readLineSync();

  print("Masukkan Semester:");
  aktif.semester = int.tryParse(stdin.readLineSync() ?? '');

  aktif.tampilkanData();
  aktif.status();

  print("\n====================\n");

  // Mahasiswa Alumni
  MahasiswaAlumni alumni = MahasiswaAlumni();

  print("Masukkan Nama Alumni:");
  alumni.nama = stdin.readLineSync();

  print("Masukkan NIM:");
  alumni.nim = int.tryParse(stdin.readLineSync() ?? '');

  print("Masukkan Jurusan:");
  alumni.jurusan = stdin.readLineSync();

  print("Masukkan Tahun Lulus:");
  alumni.tahunLulus = int.tryParse(stdin.readLineSync() ?? '');

  alumni.tampilkanData();
  alumni.status();
}
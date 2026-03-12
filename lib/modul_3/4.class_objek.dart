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

mixin Mengajar {
  void mengajar() {
    print("Sedang mengajar mahasiswa");
  }
}

mixin Penelitian {
  void penelitian() {
    print("Sedang melakukan penelitian");
  }
}

mixin Administrasi {
  void administrasi() {
    print("Mengurus administrasi kampus");
  }
}

class Dosen extends Mahasiswa with Mengajar, Penelitian {
  int? nip;
  String? mataKuliah;

  Dosen({
    String? nama,
    this.nip,
    String? jurusan,
    this.mataKuliah,
  }) : super(nama: nama, jurusan: jurusan);

  void infoDosen() {
    print("Nama: $nama");
    print("NIP: $nip");
    print("Jurusan: $jurusan");
    print("Mata Kuliah: $mataKuliah");
  }
}

class Fakultas extends Mahasiswa with Administrasi {
  int? nip;
  String? namaFakultas;

  Fakultas({
    String? nama,
    this.nip,
    String? jurusan,
    this.namaFakultas,
  }) : super(nama: nama, jurusan: jurusan);

  void infoFakultas() {
    print("Nama: $nama");
    print("NIP: $nip");
    print("Jurusan: $jurusan");
    print("Fakultas: $namaFakultas");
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

  print("\n===== INPUT DATA DOSEN =====");

  Dosen dosen = Dosen();

  print("Masukkan Nama Dosen:");
  dosen.nama = stdin.readLineSync();

  print("Masukkan NIP Dosen:");
  dosen.nip = int.tryParse(stdin.readLineSync() ?? '');

  print("Masukkan Jurusan:");
  dosen.jurusan = stdin.readLineSync();

  print("Masukkan Mata Kuliah:");
  dosen.mataKuliah = stdin.readLineSync();

  print("\n===== DATA DOSEN =====");

  dosen.infoDosen();
  dosen.mengajar();
  dosen.penelitian();

  print("\n===== INPUT DATA FAKULTAS =====");

  Fakultas fakultas = Fakultas();

  print("Masukkan Nama:");
  fakultas.nama = stdin.readLineSync();

  print("Masukkan NIP:");
  fakultas.nip = int.tryParse(stdin.readLineSync() ?? '');

  print("Masukkan Jurusan:");
  fakultas.jurusan = stdin.readLineSync();

  print("Masukkan Nama Fakultas:");
  fakultas.namaFakultas = stdin.readLineSync();

  print("\n===== DATA FAKULTAS =====");

  fakultas.infoFakultas();
  fakultas.administrasi();
}
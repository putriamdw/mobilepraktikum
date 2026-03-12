import 'dart:io';

void main() {

  // Input data mahasiswa (Single)
  print("=== INPUT DATA MAHASISWA ===");

  Map<String, dynamic> mahasiswa = {};

  stdout.write("Masukkan NIM: ");
  mahasiswa['nim'] = stdin.readLineSync();

  stdout.write("Masukkan Nama: ");
  mahasiswa['nama'] = stdin.readLineSync();

  stdout.write("Masukkan Jurusan: ");
  mahasiswa['jurusan'] = stdin.readLineSync();

  stdout.write("Masukkan IPK: ");
  mahasiswa['ipk'] = double.parse(stdin.readLineSync()!);

  print("\nData Mahasiswa: $mahasiswa");

  // Ubah data berdasarkan key
  stdout.write("\nMasukkan key yang ingin diubah: ");
  String keyUbah = stdin.readLineSync()!;

  if (mahasiswa.containsKey(keyUbah)) {
    stdout.write("Masukkan value baru: ");
    mahasiswa[keyUbah] = stdin.readLineSync();
    print("Data berhasil diubah!");
  } else {
    print("Key tidak ditemukan!");
  }

  // Hapus data berdasarkan key
  stdout.write("\nMasukkan key yang ingin dihapus: ");
  String keyHapus = stdin.readLineSync()!;

  if (mahasiswa.containsKey(keyHapus)) {
    mahasiswa.remove(keyHapus);
    print("Data berhasil dihapus!");
  } else {
    print("Key tidak ditemukan!");
  }

  // Cek data berdasarkan key
  stdout.write("\nMasukkan key yang ingin dicek: ");
  String keyCek = stdin.readLineSync()!;

  if (mahasiswa.containsKey(keyCek)) {
    print("Key ditemukan dengan value: ${mahasiswa[keyCek]}");
  } else {
    print("Key tidak ditemukan!");
  }

  // Hitung jumlah data
  print("\nJumlah data dalam map: ${mahasiswa.length}");

  // Menampilkan semua key
  print("Semua key:");
  mahasiswa.keys.forEach((key) => print(key));

  // Menampilkan semua value
  print("Semua value:");
  mahasiswa.values.forEach((value) => print(value));

  // Input multiple mahasiswa
  print("\n=== INPUT MULTIPLE MAHASISWA ===");

  List<Map<String, dynamic>> listMahasiswa = [];

  stdout.write("Masukkan jumlah mahasiswa: ");
  int jumlah = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < jumlah; i++) {
    print("\n--- Mahasiswa ke-${i + 1} ---");

    Map<String, dynamic> mhs = {};

    stdout.write("Masukkan NIM: ");
    mhs['nim'] = stdin.readLineSync();

    stdout.write("Masukkan Nama: ");
    mhs['nama'] = stdin.readLineSync();

    stdout.write("Masukkan Jurusan: ");
    mhs['jurusan'] = stdin.readLineSync();

    stdout.write("Masukkan IPK: ");
    mhs['ipk'] = double.parse(stdin.readLineSync()!);

    listMahasiswa.add(mhs);
  }

  print("\n=== DATA SEMUA MAHASISWA ===");
  for (var mhs in listMahasiswa) {
    print(mhs);
  }
}
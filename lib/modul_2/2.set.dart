import 'dart:io';

void main() {
  Set<String> dataSet = {};

  // Input jumlah data awal
  stdout.write("Masukkan jumlah data: ");
  int jumlah = int.parse(stdin.readLineSync()!);

  // Input data awal
  for (int i = 0; i < jumlah; i++) {
    stdout.write("Data ke-${i + 1}: ");
    String input = stdin.readLineSync()!;
    dataSet.add(input);
  }

  // Menampilkan semua data
  print("\n=== SEMUA DATA ===");
  int no = 1;
  for (String item in dataSet) {
    print("$no. $item");
    no++;
  }

  print("Total data: ${dataSet.length}");

  // Tambah data baru
  stdout.write("Masukkan data baru: ");
  String dataBaru = stdin.readLineSync()!;

  if (dataSet.contains(dataBaru)) {
    print('Data "$dataBaru" sudah ada di Set!');
  } else {
    dataSet.add(dataBaru);
    print('Data "$dataBaru" berhasil ditambahkan!');
  }

  // Hapus data
  stdout.write("Masukkan data yang ingin dihapus: ");
  String hapus = stdin.readLineSync()!;

  if (dataSet.contains(hapus)) {
    dataSet.remove(hapus);
    print('Data "$hapus" berhasil dihapus!');
  } else {
    print('Data "$hapus" tidak ada di Set!');
  }

  // Cek data
  stdout.write("Masukkan data yang ingin dicek: ");
  String cek = stdin.readLineSync()!;

  if (dataSet.contains(cek)) {
    print('Data "$cek" ada di Set!');
  } else {
    print('Data "$cek" tidak ada di Set!');
  }
}
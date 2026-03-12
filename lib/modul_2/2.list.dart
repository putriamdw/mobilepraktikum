import 'dart:io';

void main() {
  List<String> dataList = [];

  // Input jumlah data
  stdout.write("Masukkan jumlah data: ");
  int jumlah = int.parse(stdin.readLineSync()!);

  // Input isi data
  for (int i = 0; i < jumlah; i++) {
    stdout.write("Data ke-$i: ");
    dataList.add(stdin.readLineSync()!);
  }

  // Menampilkan data awal
  print("\nData awal: $dataList");

  // Menampilkan berdasarkan index
  stdout.write("Masukkan index yang ingin ditampilkan: ");
  int indexTampil = int.parse(stdin.readLineSync()!);

  if (indexTampil >= 0 && indexTampil < dataList.length) {
    print("Data: ${dataList[indexTampil]}");
  } else {
    print("Index tidak valid!");
  }

  // Mengubah berdasarkan index
  stdout.write("Masukkan index yang ingin diubah: ");
  int indexUbah = int.parse(stdin.readLineSync()!);

  if (indexUbah >= 0 && indexUbah < dataList.length) {
    stdout.write("Masukkan data baru: ");
    dataList[indexUbah] = stdin.readLineSync()!;
  }

  // Menghapus berdasarkan index
  stdout.write("Masukkan index yang ingin dihapus: ");
  int indexHapus = int.parse(stdin.readLineSync()!);

  if (indexHapus >= 0 && indexHapus < dataList.length) {
    dataList.removeAt(indexHapus);
  }

  // Hasil akhir
  print("\n=== SEMUA DATA ===");
  for (int i = 0; i < dataList.length; i++) {
    print("Index $i: ${dataList[i]}");
  }
}
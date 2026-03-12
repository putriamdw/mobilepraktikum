import 'dart:io';

void main() {
  // Membuat map dengan data awal
  Map<String, String> data = {
    'Anang': '081234567890',
    'Arman': '082345678901',
    'Doni': '083456789012',
  };
  print('Data: $data');

  // Menambahkan data ke map
  data['Rio'] = '084567890123';
  print('Data setelah ditambahkan: $data');

  // Mengakses data berdasarkan key
  print('Nomor Anang: ${data['Anang']}');
}

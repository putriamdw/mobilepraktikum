import 'package:mobilepraktikum/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';

class MahasiswaAktifRepository {
  Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      MahasiswaAktifModel(
        nama: 'Budi Santoso',
        nim: '2021001',
        email: 'budi.santoso@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2021',
        status: 'Aktif',
        semester: '6',
      ),
      MahasiswaAktifModel(
        nama: 'Siti Rahayu',
        nim: '2021002',
        email: 'siti.rahayu@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2021',
        status: 'Aktif',
        semester: '6',
      ),
      MahasiswaAktifModel(
        nama: 'Andi Wijaya',
        nim: '2022001',
        email: 'andi.wijaya@example.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2022',
        status: 'Aktif',
        semester: '4',
      ),
    ];
  }
}
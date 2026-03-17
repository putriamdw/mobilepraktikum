import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobilepraktikum/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';
import 'package:mobilepraktikum/features/mahasiswa_aktif/data/repositories/mahasiswa_aktif_repository.dart';

final mahasiswaAktifRepositoryProvider =
Provider<MahasiswaAktifRepository>((ref) {
  return MahasiswaAktifRepository();
});

class MahasiswaAktifNotifier
    extends AutoDisposeAsyncNotifier<List<MahasiswaAktifModel>> {
  @override
  Future<List<MahasiswaAktifModel>> build() async {
    return await ref
        .read(mahasiswaAktifRepositoryProvider)
        .getMahasiswaAktifList();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(mahasiswaAktifRepositoryProvider)
          .getMahasiswaAktifList(),
    );
  }
}

final mahasiswaAktifNotifierProvider = AsyncNotifierProvider.autoDispose<
MahasiswaAktifNotifier, List<MahasiswaAktifModel>>(
MahasiswaAktifNotifier.new,
);
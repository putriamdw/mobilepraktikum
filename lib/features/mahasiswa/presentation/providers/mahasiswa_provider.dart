import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobilepraktikum/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:mobilepraktikum/features/mahasiswa/data/repositories/mahasiswa_repository.dart';

final mahasiswaRepositoryProvider = Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

class MahasiswaNotifier extends AutoDisposeAsyncNotifier<List<MahasiswaModel>> {
  @override
  Future<List<MahasiswaModel>> build() async {
    return await ref.read(mahasiswaRepositoryProvider).getMahasiswaList();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(mahasiswaRepositoryProvider).getMahasiswaList(),
    );
  }
}

final mahasiswaNotifierProvider =
AsyncNotifierProvider.autoDispose<MahasiswaNotifier, List<MahasiswaModel>>(
  MahasiswaNotifier.new,
);
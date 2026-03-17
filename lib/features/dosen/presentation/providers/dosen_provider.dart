import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobilepraktikum/features/dosen/data/models/dosen_model.dart';
import 'package:mobilepraktikum/features/dosen/data/repositories/dosen_repository.dart';

final dosenRepositoryProvider = Provider<DosenRepository>((ref) {
  return DosenRepository();
});

class DosenNotifier extends AutoDisposeAsyncNotifier<List<DosenModel>> {
  @override
  Future<List<DosenModel>> build() async {
    return await ref.read(dosenRepositoryProvider).getDosenList();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(dosenRepositoryProvider).getDosenList(),
    );
  }
}

final dosenNotifierProvider =
AsyncNotifierProvider.autoDispose<DosenNotifier, List<DosenModel>>(
  DosenNotifier.new,
);
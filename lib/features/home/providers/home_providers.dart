import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/genre_enum.dart';
import '../../../data/models/album_model.dart';
import '../../../data/repositories/album_repository.dart';

final albumRepositoryProvider = Provider((ref) => AlbumRepository());

final selectedGenreProvider = StateProvider<Genre?>((ref) => null);

final randomAlbumProvider =
    FutureProvider.autoDispose<AlbumModel>((ref) async {
  final repository = ref.watch(albumRepositoryProvider);
  final genre = ref.watch(selectedGenreProvider);
  return repository.fetchRandom(genre: genre?.name);
});

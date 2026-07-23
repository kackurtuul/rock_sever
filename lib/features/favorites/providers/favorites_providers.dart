import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/album_model.dart';
import '../../../data/repositories/favorite_repository.dart';

final favoriteRepositoryProvider = Provider((ref) => FavoriteRepository());

final favoritesListProvider =
    StateNotifierProvider<FavoritesNotifier, List<AlbumModel>>((ref) {
  return FavoritesNotifier(ref.watch(favoriteRepositoryProvider));
});

class FavoritesNotifier extends StateNotifier<List<AlbumModel>> {
  final FavoriteRepository _repository;

  FavoritesNotifier(this._repository) : super(_repository.getAll());

  Future<void> toggle(AlbumModel album) async {
    await _repository.toggle(album);
    state = _repository.getAll();
  }

  bool isFavorite(String albumId) => _repository.isFavorite(albumId);
}

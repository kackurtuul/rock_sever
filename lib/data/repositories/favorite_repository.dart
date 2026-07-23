import '../../core/services/hive_service.dart';
import '../models/album_model.dart';

class FavoriteRepository {
  List<AlbumModel> getAll() => HiveService.favoritesBox.values.toList();

  bool isFavorite(String albumId) =>
      HiveService.favoritesBox.values.any((album) => album.id == albumId);

  Future<void> toggle(AlbumModel album) async {
    final box = HiveService.favoritesBox;
    final existingKey = box.keys.cast<dynamic>().firstWhere(
          (key) => box.get(key)?.id == album.id,
          orElse: () => null,
        );
    if (existingKey != null) {
      await box.delete(existingKey);
    } else {
      await box.add(album);
    }
  }
}

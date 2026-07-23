import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../providers/favorites_providers.dart';
import 'widgets/favorite_album_tile.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesListProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Kitaplığım')),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'Henuz favori albümün yok.',
                style: AppTextStyles.body,
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) =>
                  FavoriteAlbumTile(album: favorites[index]),
            ),
    );
  }
}

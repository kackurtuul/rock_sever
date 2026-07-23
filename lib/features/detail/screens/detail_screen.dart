import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/album_model.dart';
import '../../favorites/providers/favorites_providers.dart';
import 'widgets/album_header.dart';
import 'widgets/spotify_launch_button.dart';
import 'widgets/comment_composer.dart';
import 'widgets/comment_section.dart';

class DetailScreen extends ConsumerWidget {
  final AlbumModel album;

  const DetailScreen({super.key, required this.album});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesListProvider);
    final isFavorite = favorites.any((favAlbum) => favAlbum.id == album.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(album.title),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            color: isFavorite ? AppColors.primary : null,
            tooltip: 'Favorilere ekle',
            onPressed: () =>
                ref.read(favoritesListProvider.notifier).toggle(album),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AlbumHeader(album: album),
          const SizedBox(height: 16),
          SpotifyLaunchButton(spotifyUrl: album.spotifyUrl),
          const Divider(height: 32),
          CommentComposer(albumId: album.id),
          const SizedBox(height: 24),
          CommentSection(albumId: album.id),
        ],
      ),
    );
  }
}

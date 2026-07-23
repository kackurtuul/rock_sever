import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../data/models/album_model.dart';
import '../../../detail/screens/detail_screen.dart';

class FavoriteAlbumTile extends StatelessWidget {
  final AlbumModel album;

  const FavoriteAlbumTile({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CachedNetworkImage(
          imageUrl: album.coverUrl,
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(album.title),
      subtitle: Text(album.artist),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => DetailScreen(album: album)),
        );
      },
    );
  }
}

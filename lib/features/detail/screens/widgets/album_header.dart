import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../data/models/album_model.dart';
import '../../providers/detail_providers.dart';

class AlbumHeader extends ConsumerWidget {
  final AlbumModel album;

  const AlbumHeader({super.key, required this.album});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(ratingSummaryProvider(album.id));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl: album.coverUrl,
            fit: BoxFit.cover,
            placeholder: (_, __) => const AspectRatio(
              aspectRatio: 1,
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(album.title, style: AppTextStyles.albumTitle),
        const SizedBox(height: 4),
        Text(album.artist, style: AppTextStyles.body),
        if (summary != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text(
                '${summary.average.toStringAsFixed(1)} · ${summary.count} yorum',
                style: AppTextStyles.body.copyWith(color: AppColors.textPrimary),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        Text(album.description, style: AppTextStyles.body),
      ],
    );
  }
}

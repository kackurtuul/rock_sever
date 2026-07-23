import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../providers/detail_providers.dart';

class CommentSection extends ConsumerWidget {
  final String albumId;

  const CommentSection({super.key, required this.albumId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final commentsAsync = ref.watch(commentsStreamProvider(albumId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Yorumlar', style: AppTextStyles.albumTitle),
        const SizedBox(height: 8),
        commentsAsync.when(
          data: (comments) => comments.isEmpty
              ? const Text(
                  'Henuz yorum yok. İlk yorumu sen yaz!',
                  style: AppTextStyles.body,
                )
              : Column(
                  children: comments
                      .map((comment) => ListTile(
                            title: Text(comment.nickname),
                            subtitle: comment.text.isEmpty
                                ? null
                                : Text(comment.text),
                            trailing: Text('${comment.rating}/5'),
                          ))
                      .toList(),
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Text(
            'Yorumlar yuklenemedi: $error',
            style: AppTextStyles.body,
          ),
        ),
      ],
    );
  }
}

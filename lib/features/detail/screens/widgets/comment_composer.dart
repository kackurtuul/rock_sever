import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../data/models/comment_model.dart';
import '../../providers/detail_providers.dart';

class CommentComposer extends ConsumerStatefulWidget {
  final String albumId;

  const CommentComposer({super.key, required this.albumId});

  @override
  ConsumerState<CommentComposer> createState() => _CommentComposerState();
}

class _CommentComposerState extends ConsumerState<CommentComposer> {
  double _rating = 0;
  final _nicknameController = TextEditingController();
  final _commentController = TextEditingController();
  bool _isSubmitting = false;
  bool _isDeleting = false;

  @override
  void dispose() {
    _nicknameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen önce bir puan ver.')),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    final nickname = _nicknameController.text.trim().isEmpty
        ? 'Anonim Dinleyici'
        : _nicknameController.text.trim();

    await ref.read(commentRepositoryProvider).addComment(
          CommentModel(
            id: '',
            albumId: widget.albumId,
            nickname: nickname,
            rating: _rating,
            text: _commentController.text.trim(),
            createdAt: DateTime.now(),
            deviceId: ref.read(deviceIdProvider),
          ),
        );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _rating = 0;
      _commentController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Yorumun eklendi.')),
    );
  }

  Future<void> _delete(String commentId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Yorumunu sil'),
        content: const Text('Bu değerlendirmeni silmek istediğine emin misin?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _isDeleting = true);
    await ref.read(commentRepositoryProvider).deleteComment(commentId);
    if (!mounted) return;
    setState(() => _isDeleting = false);
  }

  @override
  Widget build(BuildContext context) {
    final myComment = ref.watch(myCommentProvider(widget.albumId));

    if (myComment != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bu albüme zaten oy verdin', style: AppTextStyles.body),
          const SizedBox(height: 8),
          Row(
            children: [
              ...List.generate(
                5,
                (i) => Icon(
                  i < myComment.rating.round() ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 24,
                ),
              ),
              const SizedBox(width: 8),
              Text('${myComment.rating.toStringAsFixed(1)}/5', style: AppTextStyles.body),
            ],
          ),
          if (myComment.text.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text('"${myComment.text}"', style: AppTextStyles.body),
          ],
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: _isDeleting ? null : () => _delete(myComment.id),
            icon: const Icon(Icons.delete_outline, color: AppColors.primary),
            label: Text(
              _isDeleting ? 'Siliniyor...' : 'Değerlendirmeni sil',
              style: const TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Bu albüme puan ver, yorum yazmak istersen ekleyebilirsin', style: AppTextStyles.body),
        const SizedBox(height: 8),
        RatingBar.builder(
          initialRating: _rating,
          minRating: 1,
          itemCount: 5,
          itemSize: 32,
          itemBuilder: (context, _) =>
              const Icon(Icons.star, color: Colors.amber),
          onRatingUpdate: (rating) => setState(() => _rating = rating),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _nicknameController,
          style: AppTextStyles.body,
          decoration: const InputDecoration(
            hintText: 'Takma ad (opsiyonel)',
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _commentController,
          style: AppTextStyles.body,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Yorum (opsiyonel)',
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _isSubmitting ? null : _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.textPrimary,
          ),
          child: Text(_isSubmitting ? 'Gönderiliyor...' : 'Gönder'),
        ),
      ],
    );
  }
}

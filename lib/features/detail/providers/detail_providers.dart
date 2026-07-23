import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/auth_service.dart';
import '../../../data/models/comment_model.dart';
import '../../../data/repositories/comment_repository.dart';

final commentRepositoryProvider = Provider((ref) => CommentRepository());

final deviceIdProvider = Provider<String>((ref) => AuthService.currentUid);

final commentsStreamProvider =
    StreamProvider.family<List<CommentModel>, String>((ref, albumId) {
  return ref.watch(commentRepositoryProvider).watchComments(albumId);
});

/// Bu cihazin bu albume daha once biraktigi yorum varsa onu dondurur.
final myCommentProvider =
    Provider.family<CommentModel?, String>((ref, albumId) {
  final deviceId = ref.watch(deviceIdProvider);
  final comments = ref.watch(commentsStreamProvider(albumId)).valueOrNull;
  if (comments == null) return null;
  for (final comment in comments) {
    if (comment.deviceId == deviceId) return comment;
  }
  return null;
});

class RatingSummary {
  final double average;
  final int count;

  const RatingSummary({required this.average, required this.count});
}

/// Yorum akisindan turetilen ortalama puan; ekstra Firestore sorgusu gerektirmez.
final ratingSummaryProvider =
    Provider.family<RatingSummary?, String>((ref, albumId) {
  final comments = ref.watch(commentsStreamProvider(albumId)).valueOrNull;
  if (comments == null || comments.isEmpty) return null;
  final total = comments.fold<double>(0, (sum, c) => sum + c.rating);
  return RatingSummary(average: total / comments.length, count: comments.length);
});

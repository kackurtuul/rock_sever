import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/comment_model.dart';

class CommentRepository {
  final FirebaseFirestore _firestore;

  CommentRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _commentsRef =>
      _firestore.collection('comments');

  Stream<List<CommentModel>> watchComments(String albumId) {
    // Composite index gerektirmemek icin siralama client tarafinda yapiliyor;
    // albüm başına yorum sayısı düşük olduğundan bu yeterli.
    return _commentsRef.where('albumId', isEqualTo: albumId).snapshots().map(
        (snapshot) {
      final comments = snapshot.docs
          .map((doc) => CommentModel.fromFirestore(doc.id, doc.data()))
          .toList();
      comments.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return comments;
    });
  }

  Future<void> addComment(CommentModel comment) {
    return _commentsRef.add(comment.toFirestore());
  }

  Future<void> deleteComment(String commentId) {
    return _commentsRef.doc(commentId).delete();
  }
}

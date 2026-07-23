import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String id;
  final String albumId;
  final String nickname;
  final double rating;
  final String text;
  final DateTime createdAt;
  final String deviceId;

  CommentModel({
    required this.id,
    required this.albumId,
    required this.nickname,
    required this.rating,
    required this.text,
    required this.createdAt,
    required this.deviceId,
  });

  factory CommentModel.fromFirestore(String id, Map<String, dynamic> data) {
    return CommentModel(
      id: id,
      albumId: data['albumId'] as String,
      nickname: data['nickname'] as String,
      rating: (data['rating'] as num).toDouble(),
      text: data['text'] as String,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      deviceId: data['deviceId'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'albumId': albumId,
      'nickname': nickname,
      'rating': rating,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
      'deviceId': deviceId,
    };
  }
}

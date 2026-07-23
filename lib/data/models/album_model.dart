import 'package:hive/hive.dart';

part 'album_model.g.dart';

@HiveType(typeId: 0)
class AlbumModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String genre;

  @HiveField(3)
  final String coverUrl;

  @HiveField(4)
  final String description;

  @HiveField(5)
  final String spotifyUrl;

  @HiveField(6)
  final String artist;

  AlbumModel({
    required this.id,
    required this.title,
    required this.genre,
    required this.coverUrl,
    required this.description,
    required this.spotifyUrl,
    required this.artist,
  });

  factory AlbumModel.fromFirestore(String id, Map<String, dynamic> data) {
    return AlbumModel(
      id: id,
      title: data['title'] as String,
      genre: data['genre'] as String,
      coverUrl: data['coverUrl'] as String,
      description: data['description'] as String,
      spotifyUrl: data['spotifyUrl'] as String,
      artist: data['artist'] as String,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'genre': genre,
      'coverUrl': coverUrl,
      'description': description,
      'spotifyUrl': spotifyUrl,
      'artist': artist,
    };
  }
}

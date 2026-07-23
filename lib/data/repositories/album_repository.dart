import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/album_model.dart';

class AlbumRepository {
  final FirebaseFirestore _firestore;

  AlbumRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _albumsRef =>
      _firestore.collection('albums');

  Future<List<AlbumModel>> fetchAll({String? genre}) async {
    Query<Map<String, dynamic>> query = _albumsRef;
    if (genre != null) {
      query = query.where('genre', isEqualTo: genre);
    }
    final snapshot = await query.get();
    return snapshot.docs
        .map((doc) => AlbumModel.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  Future<AlbumModel> fetchRandom({String? genre}) async {
    final albums = await fetchAll(genre: genre);
    if (albums.isEmpty) {
      throw StateError('Bu tur icin henuz albüm bulunamadi.');
    }
    return albums[Random().nextInt(albums.length)];
  }
}

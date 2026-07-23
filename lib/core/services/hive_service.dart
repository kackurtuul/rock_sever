import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/album_model.dart';

class HiveService {
  HiveService._();

  static const String favoritesBoxName = 'favorites';
  static const String settingsBoxName = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(AlbumModelAdapter());
    await Hive.openBox<AlbumModel>(favoritesBoxName);
    await Hive.openBox(settingsBoxName);
  }

  static Box<AlbumModel> get favoritesBox =>
      Hive.box<AlbumModel>(favoritesBoxName);

  static Box get settingsBox => Hive.box(settingsBoxName);
}

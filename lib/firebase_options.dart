import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'dart:io' show Platform;

/// Firebase Console'daki "rock-sever" projesinden alinan Android yapilandirmasi.
/// iOS/web henuz kaydedilmedi; o platformlar eklendiginde burasi guncellenmeli.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions henuz bu platform icin yapilandirilmadi: '
      '${Platform.operatingSystem}',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC8KRoQUuzgpazfZZD7YTH35nPjoIQGEuk',
    appId: '1:1019234762462:android:aea4d871f5176592d4cc4f',
    messagingSenderId: '1019234762462',
    projectId: 'rock-sever',
    storageBucket: 'rock-sever.firebasestorage.app',
  );
}

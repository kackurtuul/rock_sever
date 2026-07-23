import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();

  /// Firebase Anonymous Auth ile her cihaza sunucu tarafinda dogrulanabilen
  /// kalici bir kimlik verir. Bu kimlik, yorum sahipligini (silme yetkisini)
  /// Firestore guvenlik kurallarinda dogrulamak icin kullanilir.
  static Future<String> ensureSignedIn() async {
    final auth = FirebaseAuth.instance;
    final current = auth.currentUser;
    if (current != null) return current.uid;

    final credential = await auth.signInAnonymously();
    return credential.user!.uid;
  }

  static String get currentUid => FirebaseAuth.instance.currentUser!.uid;
}

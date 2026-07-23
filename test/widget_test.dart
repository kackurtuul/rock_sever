// Uygulama actilirken Firebase/Hive/AdMob init gerektirdigi icin, widget
// smoke testi yerine bagimliliksiz bir birim testiyle baslatiyoruz.
// Firebase/Hive test double'lari eklendiginde HomeScreen/DetailScreen
// icin gercek widget testleri buraya eklenebilir.
import 'package:flutter_test/flutter_test.dart';

import 'package:rock_sever/core/utils/genre_enum.dart';

void main() {
  test('Her Genre degeri icin okunabilir bir label doner', () {
    for (final genre in Genre.values) {
      expect(genre.label, isNotEmpty);
    }
  });
}

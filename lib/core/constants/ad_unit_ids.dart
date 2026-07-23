import 'dart:io';

class AdUnitIds {
  AdUnitIds._();

  // TODO: Yayina almadan once gercek AdMob birim ID'leriyle degistirin.
  static String get banner => Platform.isAndroid
      ? 'ca-app-pub-3940256099942544/6300978111'
      : 'ca-app-pub-3940256099942544/2934735716';

  static String get interstitial => Platform.isAndroid
      ? 'ca-app-pub-3940256099942544/1033173712'
      : 'ca-app-pub-3940256099942544/4411468910';
}

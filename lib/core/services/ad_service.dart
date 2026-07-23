import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../constants/ad_unit_ids.dart';

class AdService {
  AdService._();
  static final AdService instance = AdService._();

  static const int _interstitialThreshold = 4;
  int _riffCount = 0;
  InterstitialAd? _interstitialAd;

  void loadInterstitial() {
    InterstitialAd.load(
      adUnitId: AdUnitIds.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitialAd = ad,
        onAdFailedToLoad: (_) => _interstitialAd = null,
      ),
    );
  }

  void registerRiffAndMaybeShow() {
    _riffCount++;
    if (_riffCount >= _interstitialThreshold && _interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null;
      _riffCount = 0;
      loadInterstitial();
    }
  }
}

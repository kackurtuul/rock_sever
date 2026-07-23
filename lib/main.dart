import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'app.dart';
import 'firebase_options.dart';
import 'core/services/hive_service.dart';
import 'core/services/ad_service.dart';
import 'core/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await AuthService.ensureSignedIn();
  await HiveService.init();
  await MobileAds.instance.initialize();
  AdService.instance.loadInterstitial();

  runApp(const ProviderScope(child: RockSeverApp()));
}

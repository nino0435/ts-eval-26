import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Soyut ödüllü reklam arayüzü: ilk sürüm AdMob SSV kullanır;
/// gerekirse aynı arayüz arkasından AppLovin MAX B planına geçilebilir.
abstract class AdUnlockService {
  Future<void> initialize();
  Future<bool> showRewardedUnlock({
    required String uid,
    required String raceId,
    required String date,
  });
}

class AdMobUnlockService implements AdUnlockService {
  // Geliştirme (debug) derlemeleri Google'ın test birimlerini kullanır; AdMob hesabının
  // gerçek ödüllü birimleri yayın derlemelerinde kullanılır.
  static const _testIos = 'ca-app-pub-3940256099942544/1712485313';
  static const _testAndroid = 'ca-app-pub-3940256099942544/5224354917';
  static const _liveIos = 'ca-app-pub-6968426479669048/9484910563';
  static const _liveAndroid = 'ca-app-pub-6968426479669048/8836550018';

  static String get _adUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (kDebugMode) return ios ? _testIos : _testAndroid;
    return ios
        ? const String.fromEnvironment('ADMOB_REWARDED_IOS', defaultValue: _liveIos)
        : const String.fromEnvironment('ADMOB_REWARDED_ANDROID', defaultValue: _liveAndroid);
  }

  @override
  Future<void> initialize() async {
    // iOS: reklam kişiselleştirmesi için izin istenir; kullanıcı reddederse reklamlar kişisel olmaz.
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      await AppTrackingTransparency.requestTrackingAuthorization();
    }
    await MobileAds.instance.initialize();
  }

  /// Reklamı gösterir. Dönen değer: reklam sonuna kadar izlendi mi.
  /// Kilidin gerçekten açılması sunucudaki AdMob SSV geri çağrısıyla olur (verifyAdUnlock);
  /// çağıran taraf ayrıca users/{uid}/unlocks/{raceId} belgesini bekler.
  @override
  Future<bool> showRewardedUnlock({
    required String uid,
    required String raceId,
    required String date,
  }) {
    final done = Completer<bool>();
    var earned = false;
    RewardedAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          ad.setServerSideOptions(
            ServerSideVerificationOptions(customData: '$uid|$raceId|$date'),
          );
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              if (!done.isCompleted) done.complete(earned);
            },
            onAdFailedToShowFullScreenContent: (ad, _) {
              ad.dispose();
              if (!done.isCompleted) done.complete(false);
            },
          );
          ad.show(
            onUserEarnedReward: (_, _) {
              earned = true;
            },
          );
        },
        onAdFailedToLoad: (_) {
          if (!done.isCompleted) done.complete(false);
        },
      ),
    );
    return done.future;
  }
}

// File di configurazione Firebase generato da google-services.json

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB1Rbpaz_ztf0-Bb_gdmbAzHwS0g0oasVA',
    appId: '1:797747744755:android:3fc2156a4a7c151c960c86',
    messagingSenderId: '797747744755',
    projectId: 'black-cyber',
    storageBucket: 'black-cyber.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB1Rbpaz_ztf0-Bb_gdmbAzHwS0g0oasVA',
    appId: '1:797747744755:ios:3fc2156a4a7c151c960c86',
    messagingSenderId: '797747744755',
    projectId: 'black-cyber',
    storageBucket: 'black-cyber.firebasestorage.app',
    iosBundleId: 'com.example.blackcyber',
  );
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        throw UnsupportedError('Firebase is not configured for this platform.');
      case TargetPlatform.fuchsia:
        throw UnsupportedError('Firebase is not configured for this platform.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCTVMyoEO2m2IAPQJ54ozdr1t_KORHJB6I',
    appId: '1:987639486224:web:0095051fe80bec65c0b795',
    messagingSenderId: '987639486224',
    projectId: 'campus-login-df81e',
    authDomain: 'campus-login-df81e.firebaseapp.com',
    storageBucket: 'campus-login-df81e.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBVV4KY6p0mLTRndrVZ9gHHqtoARkyuk3k',
    appId: '1:987639486224:android:41e39a3e41402e68c0b795',
    messagingSenderId: '987639486224',
    projectId: 'campus-login-df81e',
    storageBucket: 'campus-login-df81e.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCdGBQm-va9d6E_tj0NW19RmYTsLxaveOY',
    appId: '1:987639486224:ios:b04f35e9162ef6a8c0b795',
    messagingSenderId: '987639486224',
    projectId: 'campus-login-df81e',
    storageBucket: 'campus-login-df81e.firebasestorage.app',
    iosBundleId: 'com.example.campusAuth',
  );
}

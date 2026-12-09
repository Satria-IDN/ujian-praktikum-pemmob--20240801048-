import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.windows:
        return web;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCkXz3P9ZczkbCQzQLj2rh9ZMWJKg31Iug',
    appId: '1:456099941232:web:399ea99698fbd8c052ddb5',
    messagingSenderId: '456099941232',
    projectId: 'katalog-buku-20240801048',
    authDomain: 'katalog-buku-20240801048.firebaseapp.com',
    storageBucket: 'katalog-buku-20240801048.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCKzh7XIBZgGFAL07Jj9dcbBkwqt3qq-2E',
    appId: '1:456099941232:android:0b8202fde3bae6a252ddb5',
    messagingSenderId: '456099941232',
    projectId: 'katalog-buku-20240801048',
    storageBucket: 'katalog-buku-20240801048.firebasestorage.app',
  );
}

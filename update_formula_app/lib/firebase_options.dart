import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDcTcTo_Ewu85zN_9aHmTQc2fmn7Ur9VaE',
    appId: '1:917016406949:web:dc550c866315f09275d64c',
    messagingSenderId: '917016406949',
    projectId: 'persistence-storage',
    authDomain: 'persistence-storage.firebaseapp.com',
    storageBucket: 'persistence-storage.firebasestorage.app',
    measurementId: 'G-LL0BJC7NXC',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDcTcTo_Ewu85zN_9aHmTQc2fmn7Ur9VaE',
    appId: '1:917016406949:android:dc550c866315f09275d64c',
    messagingSenderId: '917016406949',
    projectId: 'persistence-storage',
    storageBucket: 'persistence-storage.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDcTcTo_Ewu85zN_9aHmTQc2fmn7Ur9VaE',
    appId: '1:917016406949:ios:dc550c866315f09275d64c',
    messagingSenderId: '917016406949',
    projectId: 'persistence-storage',
    storageBucket: 'persistence-storage.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDcTcTo_Ewu85zN_9aHmTQc2fmn7Ur9VaE',
    appId: '1:917016406949:macos:dc550c866315f09275d64c',
    messagingSenderId: '917016406949',
    projectId: 'persistence-storage',
    storageBucket: 'persistence-storage.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDcTcTo_Ewu85zN_9aHmTQc2fmn7Ur9VaE',
    appId: '1:917016406949:windows:dc550c866315f09275d64c',
    messagingSenderId: '917016406949',
    projectId: 'persistence-storage',
    storageBucket: 'persistence-storage.firebasestorage.app',
  );
}

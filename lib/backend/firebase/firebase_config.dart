import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCv7SVt7GhVEOML_SpfXIvM2QBYygC0nbw",
            authDomain: "iou-app-91edc.firebaseapp.com",
            projectId: "iou-app-91edc",
            storageBucket: "iou-app-91edc.firebasestorage.app",
            messagingSenderId: "215653955383",
            appId: "1:215653955383:web:bbec320a4787b546500cb2",
            measurementId: "G-Y1D35K8K7L"));
  } else {
    await Firebase.initializeApp();
  }
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBqG3mEzDo4rSn4wztMpg-P8vSpIgdhKPk",
            authDomain: "c-m-c-companion-eq9sfn.firebaseapp.com",
            projectId: "c-m-c-companion-eq9sfn",
            storageBucket: "c-m-c-companion-eq9sfn.firebasestorage.app",
            messagingSenderId: "604948593011",
            appId: "1:604948593011:web:ea8ec12a573301de55ad06",
            measurementId: "G-R9GZGLFK0C"));
  } else {
    await Firebase.initializeApp();
  }
}

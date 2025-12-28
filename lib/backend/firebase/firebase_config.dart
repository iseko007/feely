import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAUzh8EVbVZgHxgBvuL6Q3pbnby1zLwBqo",
            authDomain: "feely-6d820.firebaseapp.com",
            projectId: "feely-6d820",
            storageBucket: "feely-6d820.firebasestorage.app",
            messagingSenderId: "207664631322",
            appId: "1:207664631322:web:5ddd230652f3c101e60ba3",
            measurementId: "G-51XXPC70MR"));
  } else {
    await Firebase.initializeApp();
  }
}

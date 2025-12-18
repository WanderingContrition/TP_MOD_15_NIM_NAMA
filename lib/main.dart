import 'package:flutter/material.dart'; // Flutter core package for building UI (ui components)
import 'package:firebase_core/firebase_core.dart'; // Firebase core package for initializing Firebase (start firebase)
import 'firebase_options.dart'; // Firebase configuration options (firebase settings)
import 'pages/login_page.dart'; // Login page (login screen)

void main() async {
  //IS: Application has not started
  //FS: Flutter Bindiing Initialized, Firebase Initialized, Flutter connected to Firebase, App Launched

  WidgetsFlutterBinding.ensureInitialized();
  // Ensure Flutter binding is initialized first before Firebase

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Initialize Firebase and connect this app with firebase project with configuration data inside firebase_options.dart

  runApp(const MyApp());
  // Launch the app's flutter widget tree, starting from MyApp widget
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // IS: App widget tree not built
    // FS: MaterialApp created and LoginPage rendered as home screen

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

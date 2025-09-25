import 'package:flutter/material.dart';
import 'package:my_app/screens/navbar_screen.dart';
import 'package:my_app/screens/sign_up_screen.dart';

import 'screens/onboarding_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/welcome_screen.dart';

// Import Firebase core package
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter demo app.',
      home: SignUpScreen(), // Change this to HomeScreen() to use the home screen directly
    );
  }
}

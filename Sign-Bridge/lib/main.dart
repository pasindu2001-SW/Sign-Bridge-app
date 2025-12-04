import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'package:fyp_project/constants/colors.dart';
import 'package:fyp_project/screens/splash_screen.dart';
// import 'package:fyp_project/screens/get_started_screen.dart';
import 'package:fyp_project/screens/sign_to_text_screen_02.dart'; // <-- your SignToText screen

// Make cameras accessible globally
List<CameraDescription> cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Cameras
  cameras = await availableCameras();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sign Language Translator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: backgroundColor,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black),
        ),
      ),
      // First screen shown
      home: SplashScreen(),
      // Or directly use your SignToTextApiScreen if you want:
      // home: const SignToTextApiScreen(),
    );
  }
}

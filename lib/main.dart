import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:survey_cam_2/screens/splash_screen.dart';
import 'firebase_options.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        // home: CaptureAndStampImage());
        // home: SignUpPage());
        home: SplashScreen());
    // home: CodeGeneratorScreen());
    // yeh vala
    // home: CameraApp()
    // home: HomeScreen());
  }
}

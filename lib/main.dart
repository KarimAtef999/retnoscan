import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retnoscan/presentation/screens/auth/auth_screen.dart';
import 'data/seed_diseases.dart';
import 'firebase_options.dart';
import 'presentation/screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    //await uploadDiseasesToFirestore();

  } catch (e) {
    debugPrint("❌ Firebase initialization failed: $e");
  }

  runApp(const ProviderScope(child: RetnoScanApp()));
}

class RetnoScanApp extends StatelessWidget {
  const RetnoScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RetnoScan',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor: const Color(0xFF144272),
        scaffoldBackgroundColor: const Color(0xFF0A2647),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF144272),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          bodyLarge: TextStyle(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2C74B3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home:  AuthScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BhoomiQApp());
}

class BhoomiQApp extends StatelessWidget {
  const BhoomiQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BhoomiQ',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',

        scaffoldBackgroundColor: kBgLight,

        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryGreen,
          primary: kPrimaryGreen,
          secondary: kGold,
        ),
      ),

      home: const LoginScreen(),
    );
  }
}
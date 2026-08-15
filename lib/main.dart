import 'package:flutter/material.dart';
import 'package:deteksinanas/onboarding_screen.dart';
import 'package:deteksinanas/page/deteksi_page.dart';
import 'home_page.dart';
import 'page/list_pn.dart';
import 'package:deteksinanas/page/list.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Display SplashScreen first
    return MaterialApp(title: 'PineDetect', home: SplashScreen(), routes: {
      '/list': (context) => Penanggulangan(),
      '/awal': (context) => MainPageState(),
    });
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToOnboarding();
  }

  void _navigateToOnboarding() async {
    await Future.delayed(Duration(seconds: 3)); // Simulate splash screen delay
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF9EB23B), // Pewarnaan hijau daun
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/nanas.png'),
          ],
        ),
      ),
    );
  }
}

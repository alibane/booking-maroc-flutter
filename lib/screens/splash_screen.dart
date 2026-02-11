import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/main/navigation_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Attendre un peu pour l’animation
    Future.delayed(const Duration(seconds: 2), () {
      final auth = Provider.of<AuthProvider>(context, listen: false);

      if (auth.user != null) {
        // Utilisateur connecté → NavigationScreen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const NavigationScreen()),
        );
      } else {
        // Redirection vers Login
        Navigator.pushReplacementNamed(context, "/login");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E9D3), // beige marocain

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo animé
            AnimatedScale(
              scale: 1.2,
              duration: const Duration(milliseconds: 1200),
              curve: Curves.easeInOut,
              child: Image.asset(
                "assets/images/logo.jpg",
                height: 140,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Booking Maroc",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8B5E3C),
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 15),

            const CircularProgressIndicator(
              color: Color(0xFF8B5E3C),
            ),
          ],
        ),
      ),
    );
  }
}

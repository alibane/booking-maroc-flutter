// lib/main.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';

// Providers
import 'providers/auth_provider.dart';
import 'providers/hotel_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/reservation_provider.dart';

// Screens
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/reservations/my_reservations_screen.dart';
// ** Importation nécessaire pour la nouvelle route
import 'screens/profile/profile_screen.dart'; 

// Theme
import 'config/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const BookingMarocApp());
}

class BookingMarocApp extends StatelessWidget {
  const BookingMarocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HotelProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => ReservationProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Booking Maroc",
        theme: AppTheme.lightTheme(),
        home: const SplashScreen(),
        routes: {
          "/login": (context) => const LoginScreen(),
          "/reservations": (context) => const MyReservationsScreen(),
          // ** Nouvelle route ajoutée ici
          "/profile": (context) => const ProfileScreen(), 
        },
      ),
    );
  }
}
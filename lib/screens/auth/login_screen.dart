import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import 'register_screen.dart';
import '../main/navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final phoneController = TextEditingController();

  final Color beige = const Color(0xFFF5E9D3);
  final Color marron = const Color(0xFF8B5E3C);

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: beige,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Logo
                Image.asset(
                  "assets/images/logo.jpg",
                  height: 120,
                ),

                const SizedBox(height: 30),

                Text(
                  "Connexion",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: marron,
                  ),
                ),

                const SizedBox(height: 20),

                // ---------------------
                // Email
                // ---------------------
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // ---------------------
                // Password
                // ---------------------
                TextField(
                  controller: passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Mot de passe",
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // ---------------------
                // LOGIN BUTTON
                // ---------------------
                auth.isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: marron,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () async {
                          final ok = await auth.login(
                            emailController.text.trim(),
                            passController.text.trim(),
                          );

                          if (ok) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const NavigationScreen(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text("Email ou mot de passe incorrect"),
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Se connecter",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),

                const SizedBox(height: 25),

                // ---------------------
                // GOOGLE SIGN-IN (styled like primary login button)
                // ---------------------
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: marron,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: Image.network(
                    "https://cdn-icons-png.flaticon.com/512/300/300221.png",
                    height: 22,
                    // keep icon original colors; if it becomes invisible on dark background,
                    // consider using a white icon asset instead.
                  ),
                  label: const Text(
                    "Se connecter avec Google",
                    style: TextStyle(fontSize: 18),
                  ),
                  onPressed: () async {
                    final ok = await auth.loginWithGoogle();
                    if (ok) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NavigationScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Échec de connexion Google"),
                        ),
                      );
                    }
                  },
                ),

                const SizedBox(height: 20),

                // ---------------------
                // LOGIN PAR TÉLÉPHONE
                // ---------------------
                TextField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    labelText: "Numéro de téléphone (+212...)",
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: marron,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () async {
                    final ok = await auth.sendSmsCode(
                      phoneController.text.trim(),
                    );

                    if (ok) {
                      _openSmsDialog(context, auth);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Erreur lors de l'envoi du SMS"),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Se connecter par téléphone",
                    style: TextStyle(fontSize: 18),
                  ),
                ),

                const SizedBox(height: 25),

                // ---------------------
                // REGISTER
                // ---------------------
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegisterScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Créer un compte",
                    style: TextStyle(color: marron, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // -----------------------------
  // POPUP POUR LE CODE SMS
  // -----------------------------
  void _openSmsDialog(BuildContext context, AuthProvider auth) {
    final smsController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Code SMS"),
        content: TextField(
          controller: smsController,
          decoration: const InputDecoration(
            labelText: "Entrez le code reçu",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final ok = await auth.confirmSmsCode(smsController.text.trim());
              if (ok) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NavigationScreen(),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Code SMS incorrect"),
                  ),
                );
              }
            },
            child: const Text("Valider"),
          ),
        ],
      ),
    );
  }
}

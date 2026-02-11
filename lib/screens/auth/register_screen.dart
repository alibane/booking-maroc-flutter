import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../main/navigation_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final passConfirmController = TextEditingController();

  final Color beige = const Color(0xFFF5E9D3);
  final Color marron = const Color(0xFF8B5E3C);

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: beige,
      appBar: AppBar(
        backgroundColor: beige,
        elevation: 0,
        title: Text(
          "Créer un compte",
          style: TextStyle(
            color: marron,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: marron),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Logo
              Image.asset(
                "assets/images/logo.jpg",
                height: 120,
              ),

              const SizedBox(height: 25),

              // Titre
              Text(
                "Inscription",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: marron,
                ),
              ),

              const SizedBox(height: 25),

              // ---------------------
              // EMAIL
              // ---------------------
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // ---------------------
              // MOT DE PASSE
              // ---------------------
              TextField(
                controller: passController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Mot de passe",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // ---------------------
              // CONFIRMATION
              // ---------------------
              TextField(
                controller: passConfirmController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Confirmer le mot de passe",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ---------------------
              // REGISTER BUTTON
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
                        final email = emailController.text.trim();
                        final pass = passController.text.trim();
                        final confirm = passConfirmController.text.trim();

                        // Validation simple
                        if (email.isEmpty || pass.isEmpty || confirm.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Veuillez remplir tous les champs")),
                          );
                          return;
                        }

                        if (pass != confirm) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Les mots de passe ne correspondent pas")),
                          );
                          return;
                        }

                        final ok = await auth.register(email, pass);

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
                                content: Text("Une erreur est survenue")),
                          );
                        }
                      },
                      child: const Text(
                        "Créer le compte",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),

              const SizedBox(height: 20),

              // ---------------------
              // Déjà un compte ?
              // ---------------------
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "J'ai déjà un compte",
                  style: TextStyle(color: marron, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

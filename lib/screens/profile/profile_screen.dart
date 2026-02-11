// lib/screens/profile/profile_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart' as booking_auth;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _profileImage;
  final picker = ImagePicker();
  final TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final user = FirebaseAuth.instance.currentUser;
    nameController.text = user?.displayName ?? "";
  }

  Future<void> _changeProfileImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _profileImage = File(picked.path);
      });
    }
  }

  Future<void> _updateDisplayName() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Le nom ne peut pas être vide.")),
      );
      return;
    }

    await user.updateDisplayName(nameController.text.trim());
    await user.reload();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Nom mis à jour !")),
    );
    setState(() {});
  }

  Future<void> _changePassword() async {
    TextEditingController passController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Changer le mot de passe"),
        content: TextField(
          controller: passController,
          obscureText: true,
          decoration: const InputDecoration(hintText: "Nouveau mot de passe"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () async {
              final user = FirebaseAuth.instance.currentUser;
              try {
                await user?.updatePassword(passController.text.trim());

                if (mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Mot de passe modifié !")),
                  );
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Erreur : $e")),
                );
              }
            },
            child: const Text("Confirmer"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color beige = Color(0xFFF5E9D3);
    const Color marron = Color(0xFF8B5E3C);

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: beige,
      appBar: AppBar(
        backgroundColor: beige,
        elevation: 0,
        title: const Text(
          "Profil",
          style: TextStyle(
            color: marron,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            // 📸 Photo de profil
            GestureDetector(
              onTap: _changeProfileImage,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: marron.withOpacity(0.2),
                backgroundImage: _profileImage != null
                    ? FileImage(_profileImage!)
                    : (user?.photoURL != null
                        ? NetworkImage(user!.photoURL!)
                        : null) as ImageProvider?,
                child: _profileImage == null && user?.photoURL == null
                    ? const Icon(Icons.camera_alt, size: 40, color: marron)
                    : null,
              ),
            ),

            const SizedBox(height: 20),

            // 📝 Nom
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                label: const Text("Nom complet"),
                filled: true,
                fillColor: Colors.white,
                prefixIcon: const Icon(Icons.person, color: marron),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: marron,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: _updateDisplayName,
              child: const Text("Mettre à jour le nom", style: TextStyle(fontSize: 16)),
            ),

            const SizedBox(height: 20),

            // ✉️ Email (non modifiable)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.email, color: marron),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      user?.email ?? "Email non disponible",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔐 Changer mot de passe
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade800,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: _changePassword,
              child: const Text(
                "Changer le mot de passe",
                style: TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            // 📖 Mes réservations
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: marron,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                Navigator.pushNamed(context, "/reservations");
              },
              child: const Text("Mes réservations", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 30),

            // 🚪 Déconnexion
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () async {
                try {
                  await Provider.of<booking_auth.AuthProvider>(context, listen: false).logout();
                  // Navigate to login after successful logout
                  if (context.mounted) {
                    Navigator.of(context).pushReplacementNamed('/login');
                  }
                } catch (e) {
                  // Show error if logout fails
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Erreur lors de la déconnexion: $e")),
                    );
                  }
                }
              },
              child: const Text("Déconnexion", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

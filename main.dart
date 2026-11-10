// Importation de la bibliothèque Flutter
import 'package:flutter/material.dart';

// Importation des deux pages de l'application
import 'login.dart';
import 'signup.dart';

// Point de départ de l'application
void main() {
  // Lancement de l'application
  runApp(const MonApplication());
}

// Classe principale de l'application
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  // Construction de l'interface principale
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Suppression de la bannière DEBUG
      debugShowCheckedModeBanner: false,

      // Définition de la première page
      initialRoute: '/',

      // Définition des routes pour naviguer entre les pages
      routes: {
        '/': (context) => const PageLogin(),
        '/login': (context) => const PageLogin(),
        '/signup': (context) => const PageSignUp(),
      },
    );
  }
}
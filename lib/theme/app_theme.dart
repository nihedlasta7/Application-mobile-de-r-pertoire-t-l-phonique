// Importation de Flutter
import 'package:flutter/material.dart';

// Classe qui contient le thème de l'application
class AppTheme {

  // Définition du thème clair
  static ThemeData get lightTheme {

    // Couleur principale de l'application
    const couleurPrincipale = Color(0xFF0D2B49);

    return ThemeData(
      useMaterial3: true,

      // Définition de la couleur principale
      colorScheme: ColorScheme.fromSeed(
        seedColor: couleurPrincipale,
      ),

      // Personnalisation de la barre supérieure
      appBarTheme: const AppBarTheme(
        backgroundColor: couleurPrincipale,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      // Personnalisation du bouton flottant
      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(
        backgroundColor: couleurPrincipale,
        foregroundColor: Colors.white,
      ),
    );
  }
}
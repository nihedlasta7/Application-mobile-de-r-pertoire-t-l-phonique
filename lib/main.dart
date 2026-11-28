// Importation de la bibliothèque Flutter
import 'package:flutter/material.dart';

// Importation de la page de connexion
import 'screens/login_screen.dart';

// Importation du thème de l'application
import 'theme/app_theme.dart';

// Fonction principale de l'application
void main() {
  // Préparation de Flutter avant le lancement
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MonApplication());
}

// Classe principale de l'application
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Répertoire Téléphonique',

      // Suppression de la bannière Debug
      debugShowCheckedModeBanner: false,

      // Application du thème
      theme: AppTheme.lightTheme,

      // Première page affichée
      home: const PageLogin(),
    );
  }
}
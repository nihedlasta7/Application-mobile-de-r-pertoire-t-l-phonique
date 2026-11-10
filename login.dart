// Importation de la bibliothèque Flutter
import 'package:flutter/material.dart';

// Classe représentant la page de connexion
class PageLogin extends StatefulWidget {
  const PageLogin({super.key});

  // Création de l'état de la page
  @override
  State<PageLogin> createState() => _PageLoginState();
}

// Classe qui gère les données et les interactions de la page
class _PageLoginState extends State<PageLogin> {

  // Clé permettant de gérer et valider le formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleur du champ nom d'utilisateur
  final TextEditingController _usernameController =
      TextEditingController();

  // Contrôleur du champ mot de passe
  final TextEditingController _passwordController =
      TextEditingController();

  // Variable pour afficher ou cacher le mot de passe
  bool _obscurePassword = true;

  // Variable contenant le message d'erreur
  String? _messageErreur;

  // Libération des contrôleurs lorsqu'on quitte la page
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Fonction qui vérifie les informations de connexion
  void _seConnecter() {

    // Vérification des champs du formulaire
    if (_formKey.currentState!.validate()) {

      // Récupération du nom d'utilisateur et du mot de passe
      String username = _usernameController.text.trim();
      String password = _passwordController.text.trim();

      // Vérification des identifiants
      if (username == "admin" && password == "1234") {

        // Suppression du message d'erreur précédent
        setState(() {
          _messageErreur = null;
        });

        // Affichage d'un message de réussite
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Connexion réussie !"),
            backgroundColor: Colors.green,
          ),
        );

      } else {

        // Affichage d'un message si les identifiants sont incorrects
        setState(() {
          _messageErreur =
              "Nom d'utilisateur ou mot de passe incorrect.";
        });
      }
    }
  }

  // Construction de l'interface de connexion
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Couleur de fond de la page
      backgroundColor: Colors.white,

      // Protection de l'interface contre les zones système
      body: SafeArea(
        child: Column(
          children: [

            // En-tête de la page
            Container(
              height: 105,
              width: double.infinity,
              color: const Color(0xFF0D2B49),
              child: const Center(
                child: Text(
                  "Connexion",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Partie principale avec défilement
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  // Espacement autour de la carte
                  padding: const EdgeInsets.all(20),

                  // Carte contenant le formulaire
                  child: Card(
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(20),

                      // Formulaire de connexion
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [

                            const SizedBox(height: 15),

                            // Champ du nom d'utilisateur
                            TextFormField(
                              controller: _usernameController,
                              decoration: const InputDecoration(
                                labelText: "Nom d'utilisateur",
                                prefixIcon: Icon(Icons.person),
                                border: OutlineInputBorder(),
                              ),

                              // Vérification du champ
                              validator: (value) {
                                if (value == null ||
                                    value.trim().isEmpty) {
                                  return "Veuillez saisir votre nom";
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 20),

                            // Champ du mot de passe
                            TextFormField(
                              controller: _passwordController,

                              // Cacher ou afficher le mot de passe
                              obscureText: _obscurePassword,

                              decoration: InputDecoration(
                                labelText: "Mot de passe",
                                prefixIcon: const Icon(Icons.lock),
                                border: const OutlineInputBorder(),

                                // Icône pour afficher ou cacher le mot de passe
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),

                                  // Inversion de l'état de visibilité
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword =
                                          !_obscurePassword;
                                    });
                                  },
                                ),
                              ),

                              // Vérification du mot de passe
                              validator: (value) {
                                if (value == null ||
                                    value.trim().isEmpty) {
                                  return "Veuillez saisir votre mot de passe";
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 15),

                            // Affichage du message d'erreur si nécessaire
                            if (_messageErreur != null)
                              Text(
                                _messageErreur!,
                                style: const TextStyle(
                                  color: Colors.red,
                                ),
                              ),

                            const SizedBox(height: 15),

                            // Bouton de connexion
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _seConnecter,

                                // Personnalisation du bouton
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF0D2B49),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.all(15),
                                ),

                                child: const Text(
                                  "Se connecter",
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),

                            // Bouton mot de passe oublié
                            TextButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Fonctionnalité non disponible.",
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                "Mot de passe oublié ?",
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Bouton pour accéder à la page d'inscription
                            OutlinedButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  '/signup',
                                );
                              },
                              child: const Text("Créer un compte"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
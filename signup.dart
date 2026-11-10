// Importation de la bibliothèque Flutter
import 'package:flutter/material.dart';

// Classe représentant la page d'inscription
class PageSignUp extends StatefulWidget {
  const PageSignUp({super.key});

  // Création de l'état de la page
  @override
  State<PageSignUp> createState() => _PageSignUpState();
}

// Classe qui gère les données et les interactions de l'inscription
class _PageSignUpState extends State<PageSignUp> {

  // Clé permettant de gérer et valider le formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleur du champ prénom
  final TextEditingController _firstNameController =
      TextEditingController();

  // Contrôleur du champ nom
  final TextEditingController _lastNameController =
      TextEditingController();

  // Contrôleur du champ email
  final TextEditingController _emailController =
      TextEditingController();

  // Contrôleur du champ mot de passe
  final TextEditingController _passwordController =
      TextEditingController();

  // Contrôleur du champ confirmation du mot de passe
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Variables pour afficher ou cacher les mots de passe
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Variable qui indique si l'inscription est en cours
  bool _isLoading = false;

  // Libération des contrôleurs lorsqu'on quitte la page
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Fonction pour retourner à la page de connexion
  void _retourLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  // Fonction qui vérifie et traite l'inscription
  Future<void> _sInscrire() async {

    // Vérification des champs du formulaire
    if (_formKey.currentState!.validate()) {

      // Récupération des informations saisies
      String firstName = _firstNameController.text.trim();
      String lastName = _lastNameController.text.trim();

      String password = _passwordController.text.trim();
      String confirmPassword =
          _confirmPasswordController.text.trim();

      // Vérification de la correspondance des mots de passe
      if (password != confirmPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Les mots de passe ne correspondent pas.",
            ),
          ),
        );
        return;
      }

      // Activation de l'indicateur de chargement
      setState(() {
        _isLoading = true;
      });

      // Simulation d'une inscription pendant 2 secondes
      await Future.delayed(const Duration(seconds: 2));

      // Vérification que la page existe toujours
      if (!mounted) return;

      // Désactivation de l'indicateur de chargement
      setState(() {
        _isLoading = false;
      });

      // Affichage d'une fenêtre de confirmation
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Inscription réussie"),
            content: Text(
              "Bienvenue $firstName $lastName !",
            ),
            actions: [

              // Bouton pour retourner à la connexion
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _retourLogin();
                },
                child: const Text("Se connecter"),
              ),
            ],
          );
        },
      );
    }
  }

  // Construction de l'interface d'inscription
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // Barre supérieure de la page
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D2B49),
        foregroundColor: Colors.white,
        title: const Text("Inscription"),
        centerTitle: true,
      ),

      // Corps de la page avec défilement
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          // Carte contenant le formulaire
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(20),

              // Formulaire d'inscription
              child: Form(
                key: _formKey,
                child: Column(
                  children: [

                    const SizedBox(height: 10),

                    // Champ prénom
                    TextFormField(
                      key: const Key('firstNameField'),
                      controller: _firstNameController,
                      decoration: const InputDecoration(
                        labelText: "Prénom",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),

                      // Vérification du prénom
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return "Veuillez saisir votre prénom";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // Champ nom
                    TextFormField(
                      key: const Key('lastNameField'),
                      controller: _lastNameController,
                      decoration: const InputDecoration(
                        labelText: "Nom",
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),

                      // Vérification du nom
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return "Veuillez saisir votre nom";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // Champ email
                    TextFormField(
                      key: const Key('emailField'),
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: "Email",
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                      ),

                      // Vérification de l'email
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return "Veuillez saisir votre email";
                        }

                        if (!value.contains('@')) {
                          return "Veuillez saisir un email valide";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // Champ mot de passe
                    TextFormField(
                      key: const Key('passwordField'),
                      controller: _passwordController,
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

                        // Le mot de passe doit contenir au moins 6 caractères
                        if (value.length < 6) {
                          return "Le mot de passe doit contenir au moins 6 caractères";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // Champ confirmation du mot de passe
                    TextFormField(
                      key: const Key('confirmPasswordField'),
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      decoration: InputDecoration(
                        labelText: "Confirmer le mot de passe",
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),

                        // Icône pour afficher ou cacher la confirmation
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                        ),
                      ),

                      // Vérification du champ de confirmation
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return "Veuillez confirmer votre mot de passe";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 25),

                    // Bouton d'inscription
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        // Désactivation du bouton pendant le chargement
                        onPressed:
                            _isLoading ? null : _sInscrire,

                        // Personnalisation du bouton
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF0D2B49),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(15),
                        ),

                        // Affichage du chargement ou du texte
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "S'inscrire",
                                style: TextStyle(fontSize: 16),
                              ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Lien pour retourner à la page de connexion
                    TextButton(
                      onPressed: _retourLogin,
                      child: const Text(
                        "Déjà un compte ? Se connecter",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
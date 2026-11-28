
// Importation de Flutter pour créer l'interface graphique.
import 'package:flutter/material.dart';

// Importation de la page principale qui affiche les contacts.
import 'home_screen.dart';

// Importation de la page d'inscription.
import 'signup_screen.dart';

// Importation du service permettant de vérifier
// les informations de connexion dans SQLite.
import '../services/database_helper.dart';

// Classe représentant la page de connexion.
class PageLogin extends StatefulWidget {

  const PageLogin({super.key});

  @override
  State<PageLogin> createState() => _PageLoginState();
}

class _PageLoginState extends State<PageLogin> {

  // 1. CONTRÔLEURS ET VARIABLES

  // Contrôleur pour récupérer l'adresse e-mail saisie.
  final _emailController = TextEditingController();

  // Contrôleur pour récupérer le mot de passe saisi.
  final _passwordController = TextEditingController();

  // Clé permettant de vérifier les champs du formulaire.
  final _formKey = GlobalKey<FormState>();

  // Variable qui contrôle l'affichage du mot de passe.
  // true : mot de passe caché.
  // false : mot de passe visible.
  bool _obscurePassword = true;

  // 2. LIBÉRATION DES RESSOURCES

  // Cette fonction est appelée lorsque la page est détruite.
  // Elle libère les contrôleurs utilisés par les champs.
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  // 3. FONCTION DE CONNEXION


  // Fonction exécutée lorsque l'utilisateur clique sur le bouton Se connecter.
  Future<void> _seConnecter() async {

    // Vérification des champs du formulaire.
    // Si un champ est vide, on arrête la fonction.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Récupération de l'adresse e-mail saisie.
    // trim() supprime les espaces inutiles.
    // toLowerCase() transforme l'adresse en minuscules.
    final email = _emailController.text.trim().toLowerCase();

    // Récupération du mot de passe saisi.
    final password = _passwordController.text;

    // Recherche de l'utilisateur dans SQLite.
    // La fonction verifierUtilisateur compare l'adresse e-mail et le mot de passe.
    final utilisateur =
        await DatabaseHelper.instance.verifierUtilisateur(
      email,
      password,
    );

    // Vérification que la page existe toujours après l'opération asynchrone.
    if (!mounted) return;

    // Si un utilisateur correspondant est trouvé, la connexion est acceptée.
    if (utilisateur != null) {

      // Remplacement de la page Login par HomeScreen.
      // pushReplacement empêche de revenir à Login avec le bouton Retour du téléphone.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );

    } else {

      // Si aucun utilisateur ne correspond, affichage d'un message d'erreur.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Adresse e-mail ou mot de passe incorrect',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  // 4. CONSTRUCTION DE L'INTERFACE

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Couleur de fond de la page Login.
      backgroundColor: Colors.blueGrey[50],

      // Centrage de l'interface.
      body: Center(
        child: SingleChildScrollView(

          // Espace autour de la carte.
          // Le défilement permet d'éviter le débordement lorsque le clavier apparaît.
          padding: const EdgeInsets.all(25),

          child: Card(
            elevation: 5,

            // Définition des coins arrondis de la carte.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(25),

              // Formulaire de connexion.
              child: Form(
                key: _formKey,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // ICÔNE ET TITRE

                    const Icon(
                      Icons.contacts,
                      size: 70,
                      color: Color(0xFF0D2B49),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Répertoire Téléphonique',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D2B49),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // CHAMP ADRESSE E-MAIL

                    TextFormField(
                      controller: _emailController,

                      // Clavier adapté à la saisie d'un email.
                      keyboardType: TextInputType.emailAddress,

                      decoration: const InputDecoration(
                        labelText: 'Adresse e-mail',
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                      ),

                      // Vérification de la saisie.
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez saisir votre adresse e-mail';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // CHAMP MOT DE PASSE

                    TextFormField(
                      controller: _passwordController,

                      // Contrôle la visibilité du mot de passe.
                      obscureText: _obscurePassword,

                      decoration: InputDecoration(
                        labelText: 'Mot de passe',
                        prefixIcon: const Icon(Icons.lock),
                        border: const OutlineInputBorder(),

                        // Bouton pour afficher ou cacher le mot de passe.
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),

                          // Inversion de la valeur booléenne.
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),

                      // Vérification du mot de passe.
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez saisir votre mot de passe';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 25),

                    // BOUTON DE CONNEXION

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(

                        // Appel de la fonction de connexion.
                        onPressed: _seConnecter,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D2B49),
                          foregroundColor: Colors.white,
                        ),

                        child: const Text(
                          'Se connecter',
                          style: TextStyle(fontSize: 17),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // LIEN VERS SIGNUP

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        const Text(
                          'Vous n’avez pas de compte ?',
                        ),

                        // Navigation vers la page Signup.
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const PageSignUp(),
                              ),
                            );
                          },

                          child: const Text('S’inscrire'),
                        ),
                      ],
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

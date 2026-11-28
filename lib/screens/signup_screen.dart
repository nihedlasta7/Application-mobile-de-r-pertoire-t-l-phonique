
// Importation de la bibliothèque Flutter
// pour créer les éléments de l'interface graphique.
import 'package:flutter/material.dart';

// Importation du service qui permet
// d'enregistrer les utilisateurs dans SQLite.
import '../services/database_helper.dart';

// Classe représentant la page d'inscription.
// StatefulWidget permet de modifier l'interface
// lorsque l'utilisateur interagit avec les champs.
class PageSignUp extends StatefulWidget {

  const PageSignUp({super.key});

  @override
  State<PageSignUp> createState() => _PageSignUpState();
}

class _PageSignUpState extends State<PageSignUp> {

  // Chaque contrôleur permet de récupérer le texte saisi dans un champ du formulaire.
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Clé permettant d'identifier et de valider le formulaire.
  final _formKey = GlobalKey<FormState>();

  // Variables booléennes utilisées pour afficherou cacher les caractères des mots de passe.
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // dispose() est appelée lorsque la page est détruite.
  // On libère les contrôleurs pour éviter de consommer inutilement de la mémoire.
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  // Cette fonction est exécutée lorsque l'utilisateur clique sur le bouton S'inscrire.
  Future<void> _sInscrire() async {

    // Vérification de tous les champs du formulaire.
    // Si un champ est invalide, l'inscription s'arrête.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {

      // Enregistrement du nouvel utilisateur dans SQLite.
      // On récupère les informations saisies grâce aux contrôleurs des champs.
      await DatabaseHelper.instance.ajouterUtilisateur(
        prenom: _firstNameController.text.trim(),
        nom: _lastNameController.text.trim(),

        // trim() supprime les espaces inutiles.
        // toLowerCase() uniformise l'adresse e-mail.
        email: _emailController.text.trim().toLowerCase(),

        motDePasse: _passwordController.text,
      );

      // Vérification que la page existe toujours avant de modifier l'interface.
      if (!mounted) return;

      // Affichage d'une boîte de dialogue pour confirmer la réussite de l'inscription.
      showDialog(
        context: context,
        builder: (dialogContext) {

          return AlertDialog(
            title: const Text('Inscription réussie'),

            content: const Text(
              'Votre compte a été créé avec succès.',
            ),

            actions: [

              // Bouton permettant de fermer le message et de retourner à la page Login.
              TextButton(
                onPressed: () {

                  // Fermeture de la boîte de dialogue.
                  Navigator.pop(dialogContext);

                  // Retour à la page précédente : Login.
                  Navigator.pop(context);
                },

                child: const Text('OK'),
              ),
            ],
          );
        },
      );

    } catch (e) {

      // Si une erreur se produit pendant l'inscription, on vérifie que la page est toujours active.
      if (!mounted) return;

      // Affichage d'un message d'erreur.
      // Par exemple, si l'adresse e-mail existe déjà.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Impossible de créer le compte. Vérifiez si cet email est déjà utilisé.',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  // Cette fonction permet de quitter Signup et de retourner à l'écran de connexion.
  void _retourLogin() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Couleur de fond de la page.
      backgroundColor: Colors.blueGrey[50],

      // Barre supérieure de l'application.
      appBar: AppBar(
        title: const Text('Créer un compte'),
        backgroundColor: const Color(0xFF0D2B49),
        foregroundColor: Colors.white,
      ),

      // Centre le contenu de la page.
      body: Center(
        child: SingleChildScrollView(

          // Ajout d'un espace autour du formulaire.
          // Le défilement évite les problèmes lorsque le clavier apparaît.
          padding: const EdgeInsets.all(25),

          child: Card(
            elevation: 5,

            // Arrondir les coins de la carte.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(25),

              // Form regroupe les champs et permet de vérifier leur validité.
              child: Form(
                key: _formKey,

                child: Column(
                  children: [

                    // Icône de création de compte.
                    const Icon(
                      Icons.person_add,
                      size: 65,
                      color: Color(0xFF0D2B49),
                    ),

                    const SizedBox(height: 20),

                    // Titre du formulaire.
                    const Text(
                      'Créer un nouveau compte',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D2B49),
                      ),
                    ),

                    const SizedBox(height: 25),


                    // CHAMP PRÉNOM

                    TextFormField(
                      controller: _firstNameController,

                      decoration: const InputDecoration(
                        labelText: 'Prénom',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),

                      // Vérification du prénom.
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez saisir votre prénom';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // CHAMP NOM

                    TextFormField(
                      controller: _lastNameController,

                      decoration: const InputDecoration(
                        labelText: 'Nom',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),

                      // Le nom est obligatoire.
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez saisir votre nom';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // CHAMP EMAIL

                    TextFormField(
                      controller: _emailController,

                      // Affiche un clavier adapté aux adresses e-mail.
                      keyboardType: TextInputType.emailAddress,

                      decoration: const InputDecoration(
                        labelText: 'Adresse e-mail',
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(),
                      ),

                      // Vérification simple du format de l'email.
                      validator: (value) {
                        if (value == null ||
                            !value.contains('@') ||
                            !value.contains('.')) {
                          return 'Veuillez saisir un email valide';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // CHAMP MOT DE PASSE

                    TextFormField(
                      controller: _passwordController,

                      // Si la valeur est true, le mot de passe est caché.
                      obscureText: _obscurePassword,

                      decoration: InputDecoration(
                        labelText: 'Mot de passe',
                        prefixIcon: const Icon(Icons.lock),
                        border: const OutlineInputBorder(),

                        // Icône permettant de montrer ou cacher le mot de passe.
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),

                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),

                      // Le mot de passe doit contenir au minimum 6 caractères.
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          return 'Minimum 6 caractères';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // CONFIRMATION DU MOT DE PASSE

                    TextFormField(
                      controller: _confirmPasswordController,

                      // Permet de cacher ou montrer le mot de passe de confirmation.
                      obscureText: _obscureConfirmPassword,

                      decoration: InputDecoration(
                        labelText: 'Confirmer le mot de passe',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),

                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),

                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                        ),
                      ),

                      // Vérification de la confirmation.
                      // Les deux mots de passe doivent être identiques.
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez confirmer le mot de passe';
                        }

                        if (value != _passwordController.text) {
                          return 'Les mots de passe ne correspondent pas';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 25),

                    // BOUTON D'INSCRIPTION

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(

                        // Appel de la fonction d'inscription.
                        onPressed: _sInscrire,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D2B49),
                          foregroundColor: Colors.white,
                        ),

                        child: const Text(
                          'S’inscrire',
                          style: TextStyle(fontSize: 17),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Bouton pour retourner à Login.
                    TextButton(
                      onPressed: _retourLogin,
                      child: const Text('Retour à la connexion'),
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

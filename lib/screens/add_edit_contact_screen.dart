// Importation de Flutter
import 'package:flutter/material.dart';

// Importation du modèle Contact
import '../models/contact.dart';

// Importation du service SQLite
import '../services/database_helper.dart';

// Écran d'ajout et de modification
class AddEditContactScreen extends StatefulWidget {

  // Contact facultatif
  // Null signifie qu'on ajoute un nouveau contact
  final Contact? contact;

  const AddEditContactScreen({
    super.key,
    this.contact,
  });

  @override
  State<AddEditContactScreen> createState() =>
      _AddEditContactScreenState();
}

class _AddEditContactScreenState
    extends State<AddEditContactScreen> {

  // Clé pour gérer et valider le formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs des champs
  late final TextEditingController _nomController;
  late final TextEditingController _telephoneController;
  late final TextEditingController _emailController;

  // Vérification du mode : ajout ou modification
  bool get _modeModification => widget.contact != null;

  // Initialisation des contrôleurs
  @override
  void initState() {
    super.initState();

    // En mode modification, les champs sont préremplis
    _nomController = TextEditingController(
      text: widget.contact?.nom ?? '',
    );

    _telephoneController = TextEditingController(
      text: widget.contact?.telephone ?? '',
    );

    _emailController = TextEditingController(
      text: widget.contact?.email ?? '',
    );
  }

  // Libération des contrôleurs
  @override
  void dispose() {
    _nomController.dispose();
    _telephoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // Fonction pour enregistrer le contact
  Future<void> _enregistrer() async {

    // Vérification du formulaire
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Création de l'objet Contact avec les valeurs saisies
    final contact = Contact(
      id: widget.contact?.id,
      nom: _nomController.text.trim(),
      telephone: _telephoneController.text.trim(),
      email: _emailController.text.trim().isEmpty
          ? null
          : _emailController.text.trim(),
    );

    // Si on est en mode modification
    if (_modeModification) {

      await DatabaseHelper.instance.modifierContact(contact);

    } else {

      // Sinon, on ajoute un nouveau contact
      await DatabaseHelper.instance.ajouterContact(contact);
    }

    // Vérification que la page existe toujours
    if (!mounted) return;

    // Retour à la page précédente
    // La valeur true permet de rafraîchir la liste
    Navigator.pop(context, true);
  }

  // Construction de l'interface
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Titre selon le mode
      appBar: AppBar(
        title: Text(
          _modeModification
              ? 'Modifier un contact'
              : 'Ajouter un contact',
        ),
      ),

      // Corps de la page
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        // Formulaire
        child: Form(
          key: _formKey,

          child: Column(
            children: [

              // Champ du nom
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom complet',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),

                // Validation du nom
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le nom';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // Champ du numéro de téléphone
              TextFormField(
                controller: _telephoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Téléphone',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),

                // Validation du numéro
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le numéro de téléphone';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // Champ email facultatif
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email (facultatif)',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              // Bouton d'enregistrement
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _enregistrer,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D2B49),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),

                  child: Text(
                    _modeModification
                        ? 'Enregistrer les modifications'
                        : 'Ajouter',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
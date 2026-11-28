// Importation de Flutter
import 'package:flutter/material.dart';

// Importation du modèle Contact
import '../models/contact.dart';

// Importation du service SQLite
import '../services/database_helper.dart';

// Importation du widget ContactCard
import '../widgets/contact_card.dart';

// Importation du formulaire d'ajout et modification
import 'add_edit_contact_screen.dart';

// Page principale de l'application
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Instance du service de base de données
  final DatabaseHelper _database = DatabaseHelper.instance;

  // Liste qui contient les contacts
  List<Contact> _contacts = [];

  // Variable qui indique si les données sont en cours de chargement
  bool _chargement = true;

  // Fonction exécutée au démarrage de la page
  @override
  void initState() {
    super.initState();

    // Chargement des contacts depuis SQLite
    _chargerContacts();
  }

  // Fonction pour récupérer les contacts
  Future<void> _chargerContacts() async {

    final contacts = await _database.obtenirContacts();

    // Vérification que la page existe toujours
    if (!mounted) return;

    // Mise à jour de la liste
    setState(() {
      _contacts = contacts;
      _chargement = false;
    });
  }

  // Fonction pour ouvrir le formulaire
  // Si contact est null : ajout
  // Sinon : modification
  Future<void> _ouvrirFormulaire({Contact? contact}) async {

    final resultat = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return AddEditContactScreen(
            contact: contact,
          );
        },
      ),
    );

    // Actualisation de la liste après l'enregistrement
    if (resultat == true) {
      _chargerContacts();
    }
  }

  // Fonction pour demander confirmation avant suppression
  Future<void> _confirmerSuppression(Contact contact) async {

    final confirmer = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer le contact'),

          content: Text(
            'Voulez-vous supprimer ${contact.nom} ?',
          ),

          actions: [

            // Bouton Annuler
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Annuler'),
            ),

            // Bouton Supprimer
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    // Si l'utilisateur confirme la suppression
    if (confirmer == true && contact.id != null) {

      await _database.supprimerContact(contact.id!);

      // Actualisation de la liste
      _chargerContacts();
    }
  }

  // Construction de l'interface
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Barre supérieure
      appBar: AppBar(
        title: const Text('Répertoire Téléphonique'),
      ),

      // Corps de la page
      body: _chargement

          // Affichage pendant le chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )

          // Message si la liste est vide
          : _contacts.isEmpty
              ? const Center(
                  child: Text(
                    'Aucun contact. Appuyez sur + pour ajouter.',
                  ),
                )

              // Affichage de la liste des contacts
              : ListView.builder(
                  padding: const EdgeInsets.all(12),

                  // Nombre de contacts
                  itemCount: _contacts.length,

                  // Construction de chaque carte
                  itemBuilder: (context, index) {

                    final contact = _contacts[index];

                    return ContactCard(
                      contact: contact,

                      // Action de modification
                      onModifier: () {
                        _ouvrirFormulaire(contact: contact);
                      },

                      // Action de suppression
                      onSupprimer: () {
                        _confirmerSuppression(contact);
                      },
                    );
                  },
                ),

      // Bouton flottant pour ajouter un contact
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _ouvrirFormulaire();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
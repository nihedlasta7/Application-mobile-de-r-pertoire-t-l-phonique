// Importation de Flutter
import 'package:flutter/material.dart';

// Importation du modèle Contact
import '../models/contact.dart';

// Widget qui représente une carte de contact
class ContactCard extends StatelessWidget {

  // Contact à afficher
  final Contact contact;

  // Fonctions exécutées lorsqu'on choisit Modifier ou Supprimer
  final VoidCallback onModifier;
  final VoidCallback onSupprimer;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onModifier,
    required this.onSupprimer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),

      child: ListTile(

        // Avatar avec la première lettre du nom
        leading: CircleAvatar(
          child: Text(
            contact.nom.isNotEmpty
                ? contact.nom[0].toUpperCase()
                : '?',
          ),
        ),

        // Nom du contact
        title: Text(contact.nom),

        // Téléphone et email
        subtitle: Text(
          contact.email == null || contact.email!.isEmpty
              ? contact.telephone
              : '${contact.telephone}\n${contact.email}',
        ),

        // Menu des actions
        trailing: PopupMenuButton<String>(
          onSelected: (choix) {

            // Si l'utilisateur choisit Modifier
            if (choix == 'modifier') {
              onModifier();
            }

            // Si l'utilisateur choisit Supprimer
            if (choix == 'supprimer') {
              onSupprimer();
            }
          },

          // Options du menu
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: 'modifier',
              child: Text('Modifier'),
            ),
            PopupMenuItem(
              value: 'supprimer',
              child: Text('Supprimer'),
            ),
          ],
        ),
      ),
    );
  }
}
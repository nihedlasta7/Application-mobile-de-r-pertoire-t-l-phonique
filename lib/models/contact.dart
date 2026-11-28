// Classe qui représente un contact
class Contact {

  // Identifiant unique du contact
  final int? id;

  // Informations du contact
  final String nom;
  final String telephone;
  final String? email;

  // Constructeur de la classe Contact
  const Contact({
    this.id,
    required this.nom,
    required this.telephone,
    this.email,
  });

  // Conversion d'un objet Contact en Map
  // Cette méthode permet d'enregistrer les données dans SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'telephone': telephone,
      'email': email,
    };
  }

  // Conversion d'une ligne SQLite en objet Contact
  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'] as int?,
      nom: map['nom'] as String,
      telephone: map['telephone'] as String,
      email: map['email'] as String?,
    );
  }
}
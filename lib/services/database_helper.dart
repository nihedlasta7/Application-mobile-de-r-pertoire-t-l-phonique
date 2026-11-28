
// Importation de la bibliothèque path pour construire correctement le chemin du fichier de la base de données.
import 'package:path/path.dart';

// Importation de SQLite pour créer et gérer la base de données.
import 'package:sqflite/sqflite.dart';

// Importation de la classe Contact qui représente un contact.
import '../models/contact.dart';

// Classe responsable de toutes les opérations effectuées sur la base de données SQLite.
class DatabaseHelper {

  // Constructeur privé :empêche la création de plusieurs objets DatabaseHelper depuis les autres fichiers de l'application.
  DatabaseHelper._();

  // Création d'une instance unique de DatabaseHelper.
  // Cette instance sera utilisée dans toute l'application.
  static final DatabaseHelper instance = DatabaseHelper._();

  // Variable statique qui contient la connexion à la base.
  // Elle est initialisée à null au premier lancement.
  static Database? _database;

  // Getter permettant d'accéder à la base de données.
  // Il vérifie si la base est déjà ouverte avant de l'initialiser.
  Future<Database> get database async {

    // Si la base existe déjà, on retourne la même connexion.
    if (_database != null) {
      return _database!;
    }

    // Sinon, on appelle la fonction d'initialisation pour créer ou ouvrir la base de données.
    _database = await _initialiserBaseDeDonnees();

    return _database!;
  }

  // Fonction responsable de la création et de l'ouverture du fichier de la base de données.
  Future<Database> _initialiserBaseDeDonnees() async {

    // Récupération du dossier où SQLite stocke ses bases.
    // join permet de construire un chemin compatible avec le système utilisé.
    final chemin = join(
      await getDatabasesPath(),
      'repertoire.db',
    );

    // Ouverture de la base de données.
    // Si le fichier n'existe pas, SQLite le crée.
    return openDatabase(
      chemin,

      // Version actuelle de la base de données.
      // La version 2 permet d'ajouter la table utilisateurs.
      version: 2,

      // Fonction exécutée lors de la première création de la base de données.
      onCreate: (db, version) async {

        // Création de la table contacts.
        // Elle contient les informations des contacts.
        await db.execute('''
          CREATE TABLE contacts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT NOT NULL,
            telephone TEXT NOT NULL,
            email TEXT
          )
        ''');

        // Création de la table utilisateurs.
        // Elle permet d'enregistrer les comptes créés depuis la page d'inscription.
        await db.execute('''
          CREATE TABLE utilisateurs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            prenom TEXT NOT NULL,
            nom TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            mot_de_passe TEXT NOT NULL
          )
        ''');
      },

      // Fonction exécutée lorsqu'une ancienne base doit être mise à jour vers une nouvelle version.
      onUpgrade: (db, oldVersion, newVersion) async {

        // Si l'ancienne version est inférieure à 2, on ajoute la nouvelle table utilisateurs.
        // La table contacts existante est conservée.
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE utilisateurs (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              prenom TEXT NOT NULL,
              nom TEXT NOT NULL,
              email TEXT NOT NULL UNIQUE,
              mot_de_passe TEXT NOT NULL
            )
          ''');
        }
      },
    );
  }

  // CREATE : ajouter un nouveau contact dans SQLite.
  Future<int> ajouterContact(Contact contact) async {

    // Récupération de la connexion à la base.
    final db = await database;

    // Insertion du contact dans la table contacts.
    // toMap transforme l'objet Contact en données enregistrables.
    return db.insert(
      'contacts',
      contact.toMap(),
    );
  }

  // READ : récupérer tous les contacts enregistrés.
  Future<List<Contact>> obtenirContacts() async {

    // Récupération de la connexion à la base.
    final db = await database;

    // Lecture de toutes les lignes de la table contacts.
    // Les contacts sont classés par ordre alphabétique.
    final resultat = await db.query(
      'contacts',
      orderBy: 'nom COLLATE NOCASE ASC',
    );

    // Transformation de chaque ligne SQLite en objet Contact.
    // La méthode fromMap réalise cette conversion.
    return resultat
        .map((ligne) => Contact.fromMap(ligne))
        .toList();
  }

  // UPDATE : modifier les informations d'un contact existant.
  Future<int> modifierContact(Contact contact) async {

    // Récupération de la connexion à la base.
    final db = await database;

    // Conversion du contact en Map.
    // remove('id') évite de modifier son identifiant.
    final donnees = contact.toMap()..remove('id');

    // Mise à jour du contact dans la table contacts.
    return db.update(
      'contacts',
      donnees,

      // La condition WHERE permet de sélectionner uniquement le contact qui possède cet identifiant.
      where: 'id = ?',

      // Valeur utilisée pour remplacer le point d'interrogation.
      whereArgs: [contact.id],
    );
  }

  // DELETE : supprimer un contact de la base de données.
  Future<int> supprimerContact(int id) async {

    // Récupération de la connexion à la base.
    final db = await database;

    // Suppression du contact correspondant à l'identifiant reçu.
    return db.delete(
      'contacts',

      // Condition permettant de supprimer le bon contact.
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // CREATE : enregistrer un nouvel utilisateur après avoir rempli le formulaire Signup.
  Future<int> ajouterUtilisateur({
    required String prenom,
    required String nom,
    required String email,
    required String motDePasse,
  }) async {

    // Récupération de la connexion à la base.
    final db = await database;

    // Insertion des informations dans la table utilisateurs.
    // Chaque champ est associé à sa valeur.
    return db.insert(
      'utilisateurs',
      {
        'prenom': prenom,
        'nom': nom,
        'email': email,
        'mot_de_passe': motDePasse,
      },
    );
  }

  // READ : vérifier si un utilisateur existe avec l'adresse e-mail et le mot de passe saisis.
  Future<Map<String, dynamic>?> verifierUtilisateur(
    String email,
    String motDePasse,
  ) async {

    // Récupération de la connexion à la base.
    final db = await database;

    // Recherche d'un utilisateur dont l'email et le mot de passe correspondent aux valeurs saisies.
    final resultat = await db.query(
      'utilisateurs',

      // Conditions de recherche dans la table.
      where: 'email = ? AND mot_de_passe = ?',

      // Remplacement des points d'interrogation par les valeurs reçues en paramètres.
      whereArgs: [email, motDePasse],
    );

    // Si un résultat existe, on retourne les informations du premier utilisateur trouvé.
    if (resultat.isNotEmpty) {
      return resultat.first;
    }

    // Si aucun utilisateur ne correspond, on retourne null pour signaler un échec de connexion.
    return null;
  }
}

# Répertoire Téléphonique — structure organisée

Ce dossier est un modèle Flutter organisé selon les couches vues dans le cours :
`models`, `services`, `screens`, `widgets` et `theme`.

## Contenu
- `models/contact.dart` : modèle Contact.
- `services/database_helper.dart` : base SQLite et opérations CRUD.
- `screens/` : écrans de l'application.
- `widgets/contact_card.dart` : carte réutilisable pour afficher un contact.
- `theme/app_theme.dart` : thème global.
- `main.dart` : point d'entrée.

## Pour l'utiliser
1. Crée un nouveau projet Flutter :
   ```bash
   flutter create repertoire_telephonique
   ```
2. Copie le contenu du dossier `lib/` de cette archive dans le dossier `lib/` de ton projet.
3. Remplace le contenu de `pubspec.yaml` par les dépendances indiquées ci-dessous, ou ajoute seulement `sqflite` et `path` à ton fichier existant.
4. Dans le terminal, à la racine du projet :
   ```bash
   flutter pub get
   flutter run
   ```

## Dépendances à ajouter dans pubspec.yaml
```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.4.2
  path: ^1.9.1
```

## Important : tes pages Login et Signup existantes
Les fichiers `login_screen.dart` et `signup_screen.dart` sont des emplacements préparés pour ton code actuel.
Copie le code de tes pages Login et Signup dedans, puis adapte les imports et la navigation.
Le modèle démarre directement sur la liste des contacts pour te permettre de tester SQLite et le CRUD indépendamment.

## CRUD inclus
- Ajouter un contact
- Afficher les contacts
- Modifier un contact
- Supprimer un contact avec confirmation

La base SQLite est créée automatiquement au premier lancement.

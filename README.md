# 🌍 BucketList

Une application Flutter qui présente un catalogue d'expériences et de voyages à vivre (safari, trek, gastronomie, sports extrêmes...), avec recherche, filtres par catégorie, favoris et une liste de souhaits personnelle ("Bucket List").

## ✨ Fonctionnalités

- **Catalogue d'activités** — liste d'expériences avec image, prix, catégorie et description
- **Recherche en temps réel** par titre ou catégorie
- **Filtres par catégorie** (Voyage, Aventure, Sport, Nature, Gastronomie, Culture, Luxe, Extrême) sous forme de chips horizontaux
- **Favoris** — marquer une activité avec un cœur (♡ → ❤️)
- **Bucket List** — ajouter/retirer une activité de sa liste de souhaits, avec compteur dans l'AppBar
- **Écran de détail** avec animation Hero, description complète et actions rapides
- **UI animée** : transitions de page, apparition en fondu des cartes, effet de pression au tap

## 🛠️ Stack technique

- [Flutter](https://flutter.dev/) (Material 3)
- Dart pur, sans dépendance de gestion d'état externe (state local via `StatefulWidget` / `setState`)

## 🚀 Démarrer le projet

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installé
- Un émulateur Android (ou un appareil physique connecté)

### Lancer l'application

```bash
# Démarrer l'émulateur (exemple avec un Pixel)
emulator -avd Pixel_API_34

# Se placer dans le dossier du projet
cd "BucketList"

# Récupérer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

## 📂 Structure du projet

```
lib/
└── main.dart   # Point d'entrée : thème, modèles, écrans (Home + Détail), widgets UI
```

## 📸 Aperçu

| Accueil | Détail |
|---|---|
| Liste filtrable d'activités avec favoris | Description complète, ajout à la Bucket List |

## 👤 Auteur

Projet réalisé dans le cadre du cursus **Ynov - Développement Mobile**.

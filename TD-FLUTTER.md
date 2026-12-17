# TD Flutter — API et gestion d’état

## Informations de l’étudiant

- **Nom et prénoms :** Brou Ange Allen Melvice
- **Filière :** Licence 3 MIAGE
- **Groupe :** 1
- **Dépôt GitHub :** https://github.com/Zaoraxu/TD-Flutter

## Présentation

Cette application Flutter réalise une mini-boutique connectée à l’API Fake Store. Elle présente des produits, leurs prix et leurs notes, et permet de gérer une liste de favoris et un panier.

Les prix de l’API étant en dollars, l’application les affiche en FCFA (XOF) avec un taux indicatif fixe de 1 USD = 613,495 FCFA, consulté le 17 décembre 2026. La valeur originale de l’API reste conservée pour la conversion. Le taux est à actualiser si nécessaire.

## Fonctionnalités

- Chargement asynchrone du catalogue REST avec états chargement, succès et erreur, et possibilité de réessayer.
- Modèle `Product` avec conversion JSON et prix converti depuis `num`.
- Gestion de l’état avec GetX : `ProductController`, `FavoritesController` et `CartController`, injectés dans `AppBinding`.
- Liste de produits en grille, détail produit, favoris et panier.
- Quantités et total recalculés en remplaçant les lignes immuables du panier.
- Persistance locale des favoris et du panier avec `shared_preferences`.
- Bouton « Commander » qui vide le panier après confirmation.
- Tests du service HTTP avec `MockClient`, sans dépendance au réseau, et tests du panier.

## Organisation du projet

```text
lib/
  bindings/app_binding.dart
  controllers/
  models/
  screens/
  services/product_api.dart
  widgets/product_card.dart
  main.dart
test/
  product_api_test.dart
  cart_controller_test.dart
```

## Installation et lancement

Prérequis : Flutter et un appareil ou émulateur Android configuré.

```bash
flutter pub get
flutter run
```

Si le dossier `android/` ne contient pas encore les fichiers Gradle générés par Flutter, lancez `flutter create --platforms=android --project-name boutique_flutter_td .`, puis vérifiez que `android/app/src/main/AndroidManifest.xml` contient la permission `INTERNET` ci-dessous.

Pour lancer les tests et l’analyse :

```bash
flutter test
flutter analyze
```

Pour générer un APK Android :

```bash
flutter build apk --release
```

Vérification locale avec Flutter 3.50.3 : les 4 tests passent, `flutter analyze` ne signale aucun problème, `flutter build web` réussit et l’APK Android release a été compilé puis lancé sur l’émulateur.

Le manifeste principal Android doit contenir la permission Internet pour que le catalogue fonctionne dans la version release :

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

## Vérifications manuelles

1. Vérifier l’affichage du loader puis des produits depuis l’API.
2. Couper Internet, relancer le chargement et utiliser « Réessayer » après rétablissement.
3. Ajouter et retirer un favori, fermer puis relancer l’application : le favori doit rester enregistré.
4. Ajouter plusieurs fois un article au panier ; vérifier la quantité et le total, puis diminuer la quantité.
5. Fermer puis relancer l’application : le panier doit être restauré.
6. Commander : le panier se vide.

## Notes de réalisation

L’interface observe les variables GetX dans `Obx`. Le contrôleur de produits ne dépend pas des widgets ; le service HTTP accepte un client injecté, ce qui permet de le tester hors ligne. Les objets `CartLine` sont immuables et remplacés dans la liste réactive à chaque modification.

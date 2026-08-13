# Section 1 — Introduction, installation et bases de Dart

> Reformulation pédagogique à partir du cours Flutter & Dart (Matthieu Passerel).
> Contenu limité à l'introduction, l'installation et les bases de Dart.

---

## Page 1 — Découvrir Flutter et Dart

Bienvenue. Avant d'écrire la moindre ligne de code, il faut comprendre **avec quoi** on travaille.

### Qu'est-ce que Flutter ?

Flutter est un **framework open source** développé par Google. Son idée centrale est simple : **une seule base de code** pour créer des applications sur plusieurs plateformes.

Au départ, Flutter ciblait surtout **iOS** et **Android**. Ensuite, le framework s'est étendu au **Web**, puis au **desktop** (Windows, macOS, Linux).

Le langage utilisé par Flutter s'appelle **Dart**. Flutter est écrit en Dart. Pour des besoins très spécifiques à une plateforme, on peut aussi brancher du code natif (Swift / Objective-C côté Apple, Java / Kotlin côté Android). Dans ce cours, on reste à **100 % sur Dart**.

### Les widgets : les briques de l'interface

En Flutter, presque tout est un **widget**.

Un widget, c'est un élément d'interface : un texte, une image, un bouton, un conteneur, une colonne… On assemble ces briques comme des **Lego**.

- Un widget parent peut contenir un enfant (`child`) ou plusieurs enfants (`children`).
- L'ensemble forme un **arbre de widgets** (*widget tree*).
- Les widgets de base (texte, image, container, icône) servent de fondation.
- Des widgets plus avancés (listes, formulaires, animations) viendront plus tard.

Flutter ne dessine pas via une WebView. Il utilise son propre moteur de rendu (**Skia**), avec des technologies natives comme **Vulkan** (Android) ou **Metal** (iOS). Le code Dart est compilé en code natif : d'où les performances proches du natif.

### Un peu d'histoire (repères utiles)

| Année | Flutter | Dart |
|---|---|---|
| 2009–2011 | — | Naissance de Dart chez Google (Lars Bak, Kasper Lund) |
| 2015 | Idée Flutter (nom de code **Sky**) | Dart se consolide |
| 2018 | Flutter **1.0** | Dart **2.0**, virage multiplateforme |
| 2020–2021 | Flutter 2, puis desktop | Adoption croissante grâce à Flutter |
| 2022+ | Flutter 3 | Dart 3 (null safety renforcée) |

### Pourquoi choisir Flutter ? (7 raisons du cours)

1. **Multiplateforme** : un code, plusieurs cibles (mobile, web, desktop).
2. **Hot Reload** : on sauvegarde, l'UI se met à jour presque immédiatement.
3. **Widgets riches** : Material (Android) et Cupertino (iOS).
4. **Performances natives** : compilation vers du natif.
5. **Communauté** : documentation, packages, Stack Overflow, soutien Google.
6. **Apprentissage accessible** : syntaxe claire, noms de widgets explicites (`Text`, `Image`, `ElevatedButton`…).
7. **Design cohérent** : même base UI, adaptable à chaque plateforme.

### Qu'est-ce que Dart ?

Dart est un langage créé par Google, **orienté objet**, pensé pour être lisible et performant. Il sert surtout avec Flutter, mais peut aussi cibler le web (via JavaScript) ou le serveur.

Points clés vus dans le cours :

- syntaxe proche de langages comme Java / C++ ;
- **typage statique** ;
- compilation native pour le mobile / desktop ;
- écosystème de packages ;
- depuis Dart 3 : meilleure sécurité autour des valeurs nulles (*null safety*).

Pour tester du Dart sans installer tout l'environnement, le cours recommande **DartPad** (`dartpad.dev`) : un éditeur en ligne minimal pour exécuter du code rapidement.

Documentation officielle à garder sous la main : **flutter.dev** et **dart.dev**.

---

## Page 2 — Installer l'environnement

Objectif de ce chapitre : préparer la machine pour développer avec Flutter.

### Ordre recommandé

Le formateur conseille de ne pas se perdre dans l'ordre « officiel » trop strict. En pratique :

1. Installer **Android Studio** (obligatoire pour les émulateurs Android).
2. Sur Mac uniquement : installer **Xcode** (obligatoire pour iOS / simulateur).
3. Installer le **SDK Flutter** (manuellement ou via l'outil proposé par l'éditeur).
4. Vérifier l'installation avec **`flutter doctor`**.

### Android Studio

Android Studio est **indispensable**. Sans lui, vous ne configurez pas correctement les **émulateurs Android** (smartphones virtuels sur votre ordinateur).

Il sert aussi à compiler / intégrer la partie Android du projet. Le langage natif recommandé côté Android est désormais **Kotlin**.

### Xcode (Mac seulement)

Pour lancer une app Flutter sur **iOS**, il faut un Mac et **Xcode**. Sans Mac, pas de build iOS avec Flutter.

Xcode fournit le **simulateur iOS**. Sur Mac, on configure aussi souvent **Homebrew** et **CocoaPods** pour gérer certains packages natifs.

### Installer Flutter

Deux approches présentées dans le cours :

- **Automatique** via l'éditeur (plus simple : téléchargement + configuration du PATH).
- **Manuelle** : télécharger le SDK, le dézipper dans un dossier, puis ajouter Flutter aux **variables d'environnement** (PATH).

Le guide dépend de votre système : Windows, macOS, Linux ou Chrome OS. Suivez le PDF du cours ou la doc officielle sur **flutter.dev → Get Started**. Choisissez de préférence la cible **mobile** pour commencer.

### `flutter doctor`

Une fois le SDK installé, lancez :

```bash
flutter doctor
```

Cette commande liste ce qui est prêt et ce qui manque (Android toolchain, Xcode, licences, etc.). Corrigez chaque point rouge avant de créer un projet.

> Astuce du cours : si une erreur Java apparaît (« Unable to find java version »), revenez à la configuration Android Studio / JDK indiquée dans les ressources PDF.

Quand `flutter doctor` est propre, vous êtes prêt pour créer votre première application.

---

## Page 3 — Premiers pas en Dart

Dans les chapitres « Dart: … », on n'écrit **pas** d'app Flutter : on apprend le langage. Outil conseillé : **DartPad**.

### `void main`

Tout programme Dart commence par la fonction d'entrée :

```dart
void main() {
  print('Salut les codeurs');
}
```

`main` est le point de départ. Sans elle, rien ne s'exécute.

### Le point-virgule

En Dart, **chaque instruction se termine par `;`**. Même après un retour à la ligne, c'est le point-virgule qui dit au compilateur : « cette instruction est finie ».

### Les commentaires

Les commentaires ne sont **pas exécutés**. Ils servent à expliquer le code.

```dart
// Commentaire sur une ligne

/*
  Commentaire
  sur plusieurs lignes
*/
```

### `print`

`print` affiche une valeur dans la console. Utile pour **déboguer**, pas pour l'UI finale d'une application.

```dart
print('Hello');
print(42);
```

### Les variables

Une variable = un **espace mémoire nommé** qui stocke une valeur.

```dart
String prenom = 'Alice';
int age = 30;
var ville = 'Toulon'; // le type est déduit
```

#### Comment nommer une variable ?

- commencer par une **minuscule** (camelCase) : `monNom` ;
- les **classes** commencent par une majuscule : `MaClasse` ;
- caractères autorisés : lettres, chiffres, underscore `_` ;
- pas d'espaces, pas d'accents dans les identifiants.

#### `const`, `final` et privé

```dart
const pi = 3.14;          // valeur connue à la compilation, immuable
final date = DateTime.now(); // initialisée une seule fois, immuable ensuite
String _secret = 'cache'; // underscore = privé au fichier / bibliothèque
```

- `const` : doit être initialisée immédiatement, jamais modifiable.
- `final` : initialisée une seule fois (parfois plus tard), puis figée.
- `_nom` : variable **privée** (non accessible depuis un autre fichier).

### Les types de base

#### String (texte)

```dart
String message = 'Bonjour';
String autre = "Bonjour";
String multi = '''Plusieurs
lignes''';
```

On peut interpoler :

```dart
print('Salut $prenom, tu as $age ans');
```

#### int (entiers)

```dart
int score = 33;
```

#### double (décimaux)

```dart
double prix = 19.99;
```

#### bool (vrai / faux)

```dart
bool ilFaitBeau = true;
bool loveDart = false;
```

---

## Page 4 — Types avancés et collections

### `dynamic`

Avec un type classique, le type est fixé. Avec `dynamic`, le type est décidé **à l'exécution**. Flexible, mais plus risqué (bugs possibles).

```dart
dynamic valeur = 'texte';
valeur = 12; // autorisé
```

### `null` et null safety

`null` signifie « pas de valeur ». Depuis Dart moderne, une variable non nullable **doit** avoir une valeur. Pour autoriser le null, on ajoute `?` :

```dart
String? surnom; // peut être null
surnom = 'Mat';
```

Bien gérer le null évite les crashs du type *null pointer*.

### `late`

`late` annonce : « cette variable non nullable sera initialisée **plus tard**, mais avant son premier usage ».

```dart
late String titre;
titre = 'Flutter';
print(titre);
```

### Les listes (`List`)

Collection **ordonnée** avec index (0, 1, 2…).

```dart
List<String> prenoms = ['Alice', 'Bob', 'Charlie'];
print(prenoms[0]); // Alice
```

On peut y mettre plusieurs fois la même valeur.

### Les maps (`Map`)

Collection **associative** : paires **clé → valeur**. Chaque clé est unique.

```dart
Map<String, int> notes = {
  'Alice': 15,
  'Bob': 12,
};
print(notes['Alice']); // 15
```

### Les sets (`Set`)

Collection d'éléments **uniques**. Ni index ordonné comme une liste, ni paires clé/valeur comme une map.

```dart
Set<String> tags = {'flutter', 'dart', 'mobile'};
tags.add('flutter'); // ignoré : déjà présent
```

### Mini bilan

| Concept | Rôle |
|---|---|
| `main` + `;` | Point d'entrée et fin d'instruction |
| Variables | Stocker des valeurs nommées |
| `String` / `int` / `double` / `bool` | Types de base |
| `const` / `final` / `_` | Immuabilité et visibilité |
| `?` / `late` / `dynamic` | Nullabilité et flexibilité |
| `List` / `Map` / `Set` | Collections |

Vous avez maintenant le socle : Flutter + environnement + bases de Dart. La suite logique : construire des écrans avec des **widgets**.


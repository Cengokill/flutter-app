# Exercice — Application Burger Queen

> Exercice de mise en page Flutter : construire l'écran d'accueil d'une application mobile de commande de burgers.
> Pas de logique métier pour l'instant — uniquement l'interface.

---

## Page 1 — Objectif et structure de l'écran

### Objectif

Créer une application mobile simple pour un restaurant de burgers nommé **Burger Queen**.

L'exercice porte sur le **design et la disposition des widgets**. Les icônes et boutons n'ont pas besoin d'être fonctionnels : un appui ne déclenche aucune action.

### Thème visuel

- Palette dominante : **rose** (en référence au « Queen » de Burger Queen).
- Style **Material Design** : `MaterialApp`, `Scaffold`, `AppBar`.

### Structure globale

```dart
MaterialApp(
  theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
  ),
  home: Scaffold(
    appBar: AppBar(
      leading: Icon(Icons.menu),      // icône à gauche
      title: Text('Burger Queen'),    // titre centré
      actions: [Icon(Icons.search)], // icône à droite
    ),
    body: /* contenu scrollable */,
  ),
)
```

### `AppBar`

L'`AppBar` doit contenir :

- un **leading** (icône à gauche, ex. menu) ;
- un **titre centré** ;
- une **action** (icône à droite, ex. recherche).

Tous ces éléments sont des **icônes** uniquement.

### Organisation du `body`

Le corps de la page regroupe **plusieurs sections verticales**. À vous de choisir le bon layout (`Column`, `SingleChildScrollView`, `Row`, `Card`, etc.) pour que tout tienne à l'écran.

| Section | Contenu attendu |
|---|---|
| Restaurant proche | `Card` avec le texte « Mon restaurant le plus proche » + un bouton **Commander** |
| En ce moment | `Image` + texte d'accroche « Une petite faim ? » + « Venez personnaliser votre burger » |
| Mise en avant | Titre « Le meilleur de nos burgers à portée de clic » + liste **horizontale** de burgers |
| Accompagnements | Liste **horizontale** déroulante (frites, patate douce, poutine potatoes…) |
| Boissons | Liste **horizontale** déroulante (classique, eau gazeuse, orange, fraise…) |
| Desserts | Liste **horizontale** (glace Oreo, crêpe fraise, donut, cupcake) |

---

## Page 2 — Détail des sections et widgets à utiliser

### Section 1 — Restaurant le plus proche

Une **`Card`** contenant :

- un `Text` : « Mon restaurant le plus proche » ;
- un bouton **Commander** (`ElevatedButton`, `FilledButton` ou équivalent).

À vous de composer le layout interne (`Row`, `Column`, `Padding`…).

### Section 2 — En ce moment

Bloc promotionnel avec :

- une **`Image`** (asset fourni) ;
- un `Text` : « Une petite faim ? » ;
- un `Text` : « Venez personnaliser votre burger ».

### Section 3 — Nos burgers (défilement horizontal)

Titre de section + liste horizontale des burgers proposés :

- Twins
- Big Queens
- Egg Bacon
- Prince
- Cheese
- …

**Widget conseillé** : `ListView` ou `SingleChildScrollView` + `Row`, ou `ListView.builder` avec `scrollDirection: Axis.horizontal`.

Chaque burger peut être une `Card` ou un `Column` (`Image` + `Text`).

### Section 4 — Accompagnements

Liste **horizontale** au choix :

- Frites classiques
- Frites de patate douce
- Poutine
- Potatoes

Chaque élément de la liste contient une photo en cercle à gauche, et le titre à droite.

### Section 5 — Boissons

Liste **horizontale** au choix :

- Boisson classique
- Eau gazeuse
- Boisson à l'orange
- Boisson goût fraise

Chaque élément contient une image rectangulaire en format vertical, ainsi qu'un titre par-dessus l'image en haut

### Section 6 — Touche sucrée

4 images disposées sur 2 lignes :

- Glace Oreo (ligne 1, à gauche)  
- Crêpe fraise (ligne 1, à droite)
- Donut (ligne 2, à gauche)
- Cupcake (ligne 2, à droite)

Chaque image doit avoir des coins arrondis, avec un titre au centre sur fond blanc, avec bords arrondis, et le texte en pink.

### Widgets utiles (rappel)

| Besoin | Widget |
|---|---|
| Structure de page | `Scaffold` + `AppBar` |
| Bloc avec ombre | `Card` |
| Disposition verticale | `Column` |
| Disposition horizontale | `Row` |
| Défilement | `SingleChildScrollView`, `ListView` |
| Texte / image | `Text`, `Image` |
| Espacement | `Padding`, `SizedBox` |

### Ressources fournies

Des **captures d'écran** et les **assets** (images) sont fournis pour reproduire le design. Référez-vous à ces visuels pour les couleurs, tailles et espacements.

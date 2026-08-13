# Section 2 — Les widgets basiques Flutter

> Cours écrit à partir de la documentation Codabee Notion « Les Widgets Flutter »,
> contextualisé avec l'introduction aux widgets du cours Udemy.

---

## Page 1 — Qu'est-ce qu'un widget ?

Les widgets sont les éléments de base de l'interface utilisateur (UI) dans Flutter. Ils représentent des éléments visuels tels que des boutons, des textes, des images et des conteneurs. Chaque widget possède un ensemble de propriétés qui définissent son apparence et son comportement. En combinant des widgets, vous pouvez créer des interfaces utilisateur complexes et riches en fonctionnalités.

Dans le cours, on compare les widgets à des **briques de Lego** : on empile un `Scaffold`, une `AppBar`, un `Container`, une `Column`, un `Text`… et l'écran apparaît.

### StatelessWidget et StatefulWidget

#### Le StatelessWidget

Un StatelessWidget est un widget sans état. Il ne peut pas changer au fil du temps, ce qui signifie que ses propriétés sont immuables après sa création.

```dart
class MyStatelessWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Hello, world!');
  }
}
```
#### Le StatefulWidget

Un StatefulWidget est un widget avec un état mutable. Il peut changer au fil du temps en réponse aux interactions de l'utilisateur ou aux événements.

```dart
class MyStatefulWidget extends StatefulWidget {
  
  @override
  _MyStatefulWidgetState createState() => _MyStatefulWidgetState();

}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text('Counter: $_counter'),
        ElevatedButton(
          onPressed: _incrementCounter,
          child: Text('Increment'),
        ),
      ],
    );
  }
}
```
---

## Page 2 — MaterialApp

Souvent le widget racine de l'application Material. C'est lui qui lance le thème, les routes et la page d'accueil.

Le widget MaterialApp est un conteneur de haut niveau pour une application Flutter utilisant le design Material. Il encapsule plusieurs fonctionnalités essentielles telles que la gestion des thèmes, la navigation, les localisations, etc.

MaterialApp est le widget principal pour construire une application Flutter avec des composants Material Design. Il configure la plupart des éléments nécessaires pour une application, comme le thème, les routes, les titres, les couleurs, et plus encore.

### Points essentiels

- home : Le widget affiché par défaut lors du démarrage de l'application.
- routes : Une table des routes de l'application, mappant des noms de routes à des constructeurs de widgets.
- onGenerateRoute : Une fonction qui génère une route lorsqu'elle est demandée.
- onUnknownRoute : Appelé lorsque onGenerateRoute ne parvient pas à générer une route.
- navigatorKey : Une clé pour obtenir l'état du Navigator.
- navigatorObservers : Une liste d'observateurs de navigation.

### Exemple

```dart
MaterialApp(
  home: Scaffold(
    appBar: AppBar(
      title: const Text('Home'),
    ),
  ),
  debugShowCheckedModeBanner: false,
)
```
---

## Page 3 — Scaffold

Le `Scaffold` pose la structure d'une page Material : barre du haut, corps, bouton flottant, tiroir…

Le widget Scaffold est un conteneur de mise en page de haut niveau pour l'interface utilisateur. Il fournit une structure de base pour l'application, incluant des éléments comme l'AppBar, le Drawer, le Snackbar, etc. C'est souvent le widget racine de la méthode build pour une page.

Le Scaffold est utilisé pour implémenter la structure visuelle et le comportement de base des applications Material Design. Il fournit des zones pour les barres d'application, les tiroirs de navigation, les barres de bas de page, et plus encore.

### Points essentiels

- appBar : Un widget AppBar qui affiche des informations et des actions relatives à l'application.
- body : Le principal contenu visuel de la page, affiché en dessous de l'AppBar.
- floatingActionButton : Un bouton d'action flottant affiché au-dessus du body.
- floatingActionButtonLocation : La position du bouton d'action flottant.
- floatingActionButtonAnimator : Définit comment le bouton d'action flottant se déplace lorsqu'il change de position.
- persistentFooterButtons : Une liste de boutons persistants affichés en bas de la page.

### Exemple

```dart
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Exemple de Scaffold'),
      ),
      body: Center(
        child: Text('Hello, world!'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action à effectuer
        },
        child: Icon(Icons.add),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                // Action à effectuer
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                // Action à effectuer
              },
            ),
          ],
        ),
      ),
    );
  }
}
```
---

## Page 4 — AppBar

La barre d'application en haut de l'écran. Titre, actions, éventuel bouton retour.

Le widget AppBar est une barre d'application de Material Design, généralement placée en haut de l'écran. Elle fournit une structure cohérente pour les titres, les actions, les icônes de navigation, et plus encore.

AppBar est une barre horizontale utilisée pour afficher des informations et des actions relatives à l'application. Il est couramment utilisé avec le widget Scaffold pour créer une interface utilisateur structurée.

Situé généralement en haut de l'écran, l'AppBar établit une base visuelle claire pour l'application et guide intuitivement l'utilisateur dans l'interaction. Sa conception intuitive s'adapte parfaitement aux différentes tailles d'écran et résolutions, garantissant une expérience utilisateur fluide sur tous les appareils.

### Points essentiels

- leading : Un widget affiché à gauche de l'AppBar, souvent utilisé pour une icône de navigation ou un bouton de menu.
- title : Le widget principal affiché au centre de l'AppBar, généralement un texte indiquant le titre de l'écran actuel.
- actions : Une liste de widgets affichés à droite de l'AppBar, typiquement des boutons d'action ou des icônes pour des fonctionnalités spécifiques.
- flexibleSpace : Un widget flexible affiché derrière la barre d'outils, permettant d'ajouter des effets visuels ou des informations supplémentaires.
- bottom : Un widget affiché en bas de l'AppBar, souvent une barre d'onglets pour la navigation entre les différents écrans de l'application.
- elevation : Contrôle l'ombre projetée par l'AppBar, influençant son apparence et sa profondeur visuelle.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Titre de l'application"),
        actions: <Widget>[
        IconButton(
            icon: const Icon(Icons.search),
        onPressed: () {
          // Action lors de la recherche
        },
      ),
      IconButton(
        icon: const Icon(Icons.more_vert),
        onPressed: () {
          // Action pour plus d'options
        },
      ),
      ],
    ),
      body: const Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Text("Notre Application"),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
```
---

## Page 5 — Afficher du texte (TextStyle, RichText, TextSpan)

Pour afficher du texte, on utilise surtout `Text`. Le style passe par `TextStyle`. Pour un texte multi-styles, on combine `RichText` + `TextSpan`.

### TextStyle

Le widget TextStyle est une classe en Flutter qui permet de définir le style visuel du texte affiché. Il est utilisé avec des widgets comme Text, RichText, et TextSpan pour spécifier des propriétés telles que la couleur, la taille de la police, la hauteur de ligne, et bien plus encore.

- color : La couleur du texte.
- backgroundColor : La couleur d'arrière-plan du texte.
- fontFamily : La famille de polices utilisée pour le texte.
- fontFamilyFallback : Une liste de familles de polices à utiliser si la police principale n'est pas disponible.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Center(
          child: Text(
            'Bonjour, Flutter!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
              backgroundColor: Colors.yellow,
              letterSpacing: 2.0,
              wordSpacing: 5.0,
              shadows: [
                Shadow(
                  offset: Offset(2.0, 2.0),
                  blurRadius: 3.0,
                  color: Color.fromARGB(128, 0, 0, 0),
                ),
              ],
              decoration: TextDecoration.underline,
              decorationColor: Colors.red,
              decorationStyle: TextDecorationStyle.dotted,
            ),
          ),
        ),
      ),
    );
  }
}
```
### RichText

Le widget RichText en Flutter permet d'afficher du texte avec des styles multiples, des sections de texte ayant des propriétés distinctes. C'est utile pour créer des textes complexes avec différentes mises en forme.

- text : Un objet InlineSpan qui décrit le texte et ses styles. Généralement un TextSpan.
- textAlign : L'alignement horizontal du texte (left, right, center, justify).
- textDirection : La direction du texte (ltr ou rtl).
- softWrap : Si false, le texte n'est pas automatiquement renvoyé à la ligne, même s'il déborde de son conteneur.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Titre de l'application"),
    ),
      body: Center(
        child: RichText(
          text: const TextSpan(
            text: 'Bonjour, ',
            style: TextStyle(color: Colors.black, fontSize: 24),
            children: <TextSpan>[
              TextSpan(
                text: 'Flutter',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
              ),
              TextSpan(
                text: '!',
                style: TextStyle(fontStyle: FontStyle.italic, color: Colors.red),
              ),
            ],
          ),
        )
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
```
### TextSpan

Le widget TextSpan est une classe utilisée pour définir une section de texte avec un style particulier dans un widget RichText. Il permet de combiner différentes sections de texte avec des styles distincts pour créer des compositions de texte riches et complexes.

- text : La chaîne de texte à afficher.
- style : Un objet TextStyle qui définit la couleur, la taille de la police, la hauteur de ligne, la police, etc., appliqué à ce TextSpan.
- children : Une liste d'autres InlineSpan qui seront affichés après ce TextSpan. Cela permet d'imbriquer plusieurs styles de texte.
- recognizer : Un objet GestureRecognizer qui permet de détecter les gestes (comme les tapotements) sur ce TextSpan.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: RichText(
            text: const TextSpan(
              text: 'Bonjour, ',
              style: TextStyle(color: Colors.black, fontSize: 24),
              children: <TextSpan>[
                TextSpan(
                  text: 'Flutter',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
                ),
                 TextSpan(
                  text: '!',
                  style: TextStyle(fontStyle: FontStyle.italic, color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```
---

## Page 6 — Icon

Le widget Icon en Flutter est utilisé pour afficher des icônes graphiques dans une application. Il utilise une police d'icônes (comme Material Icons ou Font Awesome) pour rendre des pictogrammes vectoriels qui peuvent être stylisés de diverses manières.

Icon est un widget simple qui permet d'afficher des icônes provenant de polices d'icônes. Les icônes peuvent être redimensionnées, colorées et transformées pour s'adapter au style de l'application. C'est un moyen efficace d'ajouter des éléments graphiques aux interfaces utilisateur sans utiliser des images bitmap.

### Points essentiels

- icon : Un objet IconData qui représente l'icône à afficher.
- size : La taille de l'icône en pixels.
- color : La couleur de l'icône.
- semanticLabel : Une étiquette sémantique pour l'icône, utilisée par les technologies d'assistance.
- textDirection : La direction du texte (ltr ou rtl).
- shadows : Une liste d'ombres appliquées à l'icône.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Center(
          child: Icon(
            Icons.home,
            size: 80.0,
            color: Colors.blue,
            semanticLabel: 'Icône de maison',
            shadows: [
              Shadow(
                offset: Offset(2.0, 2.0),
                blurRadius: 3.0,
                color: Color.fromARGB(128, 0, 0, 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```
---

## Page 7 — Image

Le widget Image en Flutter est utilisé pour afficher des images. Il prend en charge plusieurs sources d'images, y compris les assets locaux, les fichiers et les images réseau, ce qui le rend extrêmement polyvalent pour l'affichage d'images dans une application Flutter.

Image est un widget qui affiche une image de manière efficace. Il peut charger et afficher des images de différentes sources comme les assets, le réseau, les fichiers locaux, et plus encore. Il propose également différentes options pour contrôler la façon dont l'image est affichée et ajustée dans son conteneur.

### Points essentiels

- image : Un objet ImageProvider qui fournit l'image à afficher.
- width : La largeur de l'image.
- height : La hauteur de l'image.
- fit : Comment l'image doit s'adapter dans son conteneur (cover, contain, fill, fitWidth, fitHeight, none, scaleDown).
- alignment : L'alignement de l'image dans son conteneur.
- repeat : Comment l'image doit se répéter si elle est plus petite que son conteneur (noRepeat, repeat, repeatX, repeatY).

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: Container(
            color: Colors.lightBlue,
            child: Image.network(
              'https://d1yei2z3i6k35z.cloudfront.net/5092652/65547e564107f_logo_white.png',
              width: 200,
              height: 100,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
```
---

## Page 8 — Card

Le widget Card en Flutter est utilisé pour créer une carte matérielle, un conteneur avec des coins arrondis et une ombre, similaire à celles utilisées dans le design de Google Material. Les cartes sont couramment utilisées pour regrouper des informations connexes de manière visuellement attrayante.

Card est un conteneur visuel qui fournit une interface utilisateur de style Material. Il est souvent utilisé pour afficher des informations groupées, comme des éléments de liste ou des sections de contenu, avec un style de carte bien défini. Les cartes peuvent contenir divers widgets enfants et sont hautement personnalisables en termes de bordure, couleur d'ombre, forme, etc.

### Points essentiels

- color : La couleur d'arrière-plan de la carte.
- elevation : La hauteur de l'ombre de la carte.
- shape : La forme de la carte, définie par un objet ShapeBorder.
- borderOnForeground : Indique si la bordure doit être peinte au-dessus de l'enfant.
- margin : Les marges autour de la carte.
- clipBehavior : Définit comment le contenu de la carte doit être coupé.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: Card(
            color: Colors.lightBlueAccent,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Container(
              width: 300,
              height: 150,
              padding: const EdgeInsets.all(16),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Titre de la carte',
                    style: TextStyle(fontSize: 24, color: Colors.deepOrange),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Ceci est un exemple de contenu dans une carte.',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
             ),
            ),
          ),
        ),
      ),
    );
  }
}
```
---

## Page 9 — CircleAvatar et FlutterLogo

Deux widgets visuels très simples : un avatar circulaire, et le logo Flutter intégré.

### CircleAvatar

Le widget CircleAvatar en Flutter est spécifiquement conçu pour afficher une image de profil ou une icône dans une forme circulaire. Il est souvent utilisé dans les applications pour représenter des utilisateurs, des contacts ou d'autres éléments circulaires.

- radius : Le rayon de l'avatar, spécifiant sa taille.
- backgroundColor : La couleur de fond de l'avatar, visible autour de l'image.
- backgroundImage : L'image à afficher dans l'avatar.
- child : Un widget enfant optionnel à afficher à l'intérieur de l'avatar.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Center(
          child: CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              'https://fastly.picsum.photos/id/1/200/300.jpg?hmac=jH5bDkLr6Tgy3oAg5khKCHeunZMHq0ehBZr6vGifPLY',
            ),
          ),
        ),
      ),
    );
  }
}
```
### FlutterLogo

Le widget FlutterLogo est utilisé pour afficher le logo officiel de Flutter dans une application Flutter. Il est souvent utilisé dans des écrans de chargement, des pages de bienvenue ou pour démontrer l'utilisation de Flutter dans des applications.

- size : La taille de l'icône du logo. Si elle n'est pas définie, le logo occupera la taille maximale possible.
- colors : Les couleurs du logo. Par défaut, il utilise les couleurs officielles de Flutter.
- textColor : La couleur du texte "Flutter" (si affiché). La valeur par défaut est un gris foncé.
- style : Le style du logo. Peut être FlutterLogoStyle.markOnly (uniquement le symbole), FlutterLogoStyle.horizontal (symbole et texte en horizontal) ou FlutterLogoStyle.stacked (symbole et texte empilés).

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Apprendre les Widgets"),
      ),
      body: const Center(
        child: FlutterLogo(
          size: 100.0,
          style: FlutterLogoStyle.stacked,
          textColor: Colors.blue,
        ),
      ),
    );
  }
}
```
---

## Page 10 — Container et BoxDecoration

`Container` structure et décore. `BoxDecoration` décrit l'arrière-plan, les bords, les ombres…

### Container

Le widget Container est l'un des widgets les plus polyvalents et couramment utilisés dans Flutter. Il est utilisé pour contenir et structurer d'autres widgets, tout en permettant de définir des décorations, des marges, des paddings, et des transformations.

- alignment : Aligne l'enfant du container à l'intérieur de lui-même.
- padding : Espace intérieur ajouté autour de l'enfant.
- color : Couleur d'arrière-plan du container (mutuellement exclusive avec decoration).
- decoration : Définie la décoration d'arrière-plan, comme une couleur, un gradient ou une image.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Titre de l'application"),
    ),
      body: Container(
        width: 200,
        height: 200,
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(2, 2),
            ),
          ],
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
```
### BoxDecoration

Le widget BoxDecoration en Flutter est utilisé pour peindre une boîte décorative derrière un widget. Il est souvent utilisé avec un Container pour ajouter des bordures, des ombres, des dégradés, des images d'arrière-plan, et d'autres décorations à un widget.

- color : La couleur de fond de la boîte.
- image : Une image d'arrière-plan à afficher dans la boîte.
- border : La bordure de la boîte, définie avec un BoxBorder.
- borderRadius : Le rayon de la bordure de la boîte, utilisé pour arrondir les coins de la boîte.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.blue,
              border: Border.all(
                color: Colors.black,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [
                 BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(5, 5),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'Hello, Flutter!',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ),
    );
  }
}
```
---

## Page 11 — Padding

Ajoute de l'espace **intérieur** autour d'un enfant. Très fréquent dans les mises en page.

Le widget Padding en Flutter est utilisé pour ajouter des marges à un seul widget enfant. Il permet de créer de l'espace vide autour du contenu d'un widget sans avoir à modifier les marges du parent.

Padding est un widget de mise en page qui ajoute de l'espace vide autour de son widget enfant. Il est très utile pour ajuster la disposition du contenu à l'intérieur d'un parent sans avoir à modifier directement les marges du parent. Le Padding est souvent utilisé pour ajouter des marges uniformes autour du contenu.

### Points essentiels

- padding : L'espacement à ajouter autour du contenu, spécifié sous forme d'objet EdgeInsetsGeometry.
- child : Le widget enfant qui sera entouré d'espacement.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            'Contenu avec padding',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
```
---

## Page 12 — SizedBox et Spacer

`SizedBox` fixe une taille ou un écart. `Spacer` prend l'espace libre dans une `Row` / `Column`.

### SizedBox

Le widget SizedBox en Flutter est utilisé pour définir une boîte de taille fixe autour de son enfant. Il est utile pour définir précisément la taille d'un widget sans avoir à utiliser un conteneur plus complexe comme Container.

- width : La largeur de la boîte.
- height : La hauteur de la boîte.
- child : Le widget enfant à placer dans la boîte de taille fixe.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Center(
          child: SizedBox(
            width: 200,
            height: 50,
            child: Text('Test dans un Sized Box. Il est fixe donc si son contenu est trop grand, il ne pourra pas être visible dans son intégralité'),
            ),
          ),
        ),
    );
  }
}
```
### Spacer

Le widget Spacer en Flutter est un élément invisible qui permet de gérer la distribution de l'espace au sein d'une mise en page. Il est particulièrement utile pour espacer uniformément les widgets dans un conteneur flexible, comme une Rowou une Column.

- flex: Facteur de flexibilité du Spacer. Il détermine la proportion de l'espace disponible que le Spacer occupera. Par défaut, la valeur est de 1.0, ce qui signifie que le Spacer occupera tout l'espace restant.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Row(
          children: <Widget>[
            // Espaceur gauche
            Text('Widget 1'),
            Spacer(
              flex: 2,
            ), // Espaceur central
            Text('Widget 2'),
            Spacer(), // Espaceur droit
          ],
        ),
      ),
    );
  }
}
```
---

## Page 13 — Center

Centre son enfant dans l'espace disponible. Simple et très utile.

Le widget Center en Flutter est utilisé pour centrer un widget enfant dans son parent. C'est un widget simple mais utile pour aligner des éléments de manière propre et élégante au centre de l'espace disponible.

Center est un widget de positionnement qui place son enfant au centre de lui-même. Il prend tout l'espace disponible de son parent et positionne son enfant de manière centrale. Si l'enfant est plus grand que l'espace disponible, il sera découpé pour s'adapter à l'espace.

### Points essentiels

- widthFactor : Si non nul, le Center prendra une largeur égale à widthFactor multipliée par la largeur de son enfant. Sinon, il prendra toute la largeur disponible.
- heightFactor : Si non nul, le Center prendra une hauteur égale à heightFactor multipliée par la hauteur de son enfant. Sinon, il prendra toute la hauteur disponible.
- child : Le widget enfant qui sera centré.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: Container(
            color: Colors.blue,
            width: 100,
            height: 100,
            child: const Center(
              child: Text(
                'Centré!',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```
---

## Page 14 — Column

Dispose les enfants **verticalement** (les uns sous les autres).

Le widget Column en Flutter est utilisé pour organiser les widgets enfants verticalement, un en dessous de l'autre. C'est l'un des widgets de mise en page les plus couramment utilisés pour créer des mises en page verticales dans une application Flutter.

Column est un widget de mise en page qui organise ses widgets enfants de haut en bas dans une colonne. Les widgets enfants sont alignés les uns en dessous des autres dans l'ordre dans lequel ils sont déclarés. Le Column étire ses widgets enfants pour correspondre à la plus grande taille disponible dans la direction perpendiculaire.

### Points essentiels

- mainAxisAlignment : L'alignement principal des widgets enfants dans la colonne (start, end, center, spaceEvenly, spaceAround, spaceBetween).
- mainAxisSize : La taille principale de la colonne elle-même (max : prend autant d'espace que possible, min : prend la taille minimale requise).
- crossAxisAlignment : L'alignement des widgets enfants dans la direction transversale à la colonne (start, end, center, stretch, baseline).
- textDirection : La direction du texte dans la colonne.
- verticalDirection : La direction dans laquelle les widgets enfants sont placés dans la colonne (down : du haut vers le bas, up : du bas vers le haut).
- textBaseline : La ligne de base utilisée pour aligner le texte dans la colonne.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text('Élément 1'),
              Text('Élément 2'),
              Text('Élément 3'),
            ],
          ),
        ),
      ),
    );
  }
}
```
---

## Page 15 — Row

Dispose les enfants **horizontalement** (les uns à côté des autres).

Le widget Row en Flutter est utilisé pour organiser les widgets enfants horizontalement, côte à côte. C'est l'un des widgets de mise en page les plus couramment utilisés pour créer des mises en page horizontales dans une application Flutter.

Row est un widget de mise en page qui organise ses widgets enfants de gauche à droite dans une ligne. Les widgets enfants sont alignés les uns à côté des autres dans l'ordre dans lequel ils sont déclarés. Le Row étire ses widgets enfants pour correspondre à la plus grande taille disponible dans la direction perpendiculaire.

### Points essentiels

- mainAxisAlignment : L'alignement principal des widgets enfants dans la ligne (start, end, center, spaceEvenly, spaceAround, spaceBetween).
- mainAxisSize : La taille principale de la ligne elle-même (max : prend autant d'espace que possible, min : prend la taille minimale requise).
- crossAxisAlignment : L'alignement des widgets enfants dans la direction transversale à la ligne (start, end, center, stretch, baseline).
- textDirection : La direction du texte dans la ligne.
- verticalDirection : La direction dans laquelle les widgets enfants sont placés dans la ligne (down : de gauche à droite, up : de droite à gauche).
- textBaseline : La ligne de base utilisée pour aligner le texte dans la ligne.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text('Élément 1'),
              Text('Élément 2'),
              Text('Élément 3'),
            ],
          ),
        ),
      ),
    );
  }
}
```
---

## Page 16 — Expanded

Dans une `Row` ou une `Column`, `Expanded` force un enfant à occuper l'espace restant.

Le widget Expanded en Flutter est utilisé pour étendre un widget dans une direction spécifique autant que possible. Il est généralement utilisé à l'intérieur de widgets tels que Row, Column, ou Flex pour occuper l'espace restant disponible dans la direction donnée.

Expanded est un widget de mise en page qui prend un seul widget enfant et l'étend pour remplir l'espace disponible dans la direction donnée. Il est couramment utilisé pour permettre à un widget de s'étendre dans une Row, une Column ou un Flex, en occupant tout l'espace restant après que les autres enfants ont été disposés.

### Points essentiels

- flex : Le facteur de flexibilité utilisé pour calculer la taille de l'enfant étendu par rapport aux autres enfants étendus dans le même parent. Par défaut, il est défini sur 1.
- child : Le widget enfant à étendre.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Row(
          children: <Widget>[
            Container(
              color: Colors.blue,
              width: 100,
              height: 100,
            ),
            Expanded(
              flex: 2,
              child: Container(
                color: Colors.green,
                height: 100,
              ),
            ),
            Container(
              color: Colors.red,
              width: 100,
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}
```
---

## Page 17 — Stack

Empile les enfants les uns **par-dessus** les autres (calques).

Le widget Stack en Flutter est utilisé pour empiler plusieurs widgets les uns sur les autres. Il est utile pour créer des mises en page où les widgets peuvent se chevaucher et être positionnés à des endroits précis de l'écran.

Stack est un widget de mise en page qui positionne ses widgets enfants les uns sur les autres dans l'ordre dans lequel ils sont déclarés. Les enfants sont empilés en fonction de leur positionnement relatif les uns aux autres, ce qui signifie que le premier enfant sera au bas de la pile et le dernier au sommet. Les widgets enfants peuvent être positionnés à l'aide de coordonnées absolues ou relatives.

### Points essentiels

- alignment : L'alignement par défaut des widgets enfants dans le Stack.
- textDirection : La direction du texte dans le Stack.
- fit : La stratégie de dimensionnement du Stack par rapport à la taille de ses enfants (loose : taille minimale nécessaire, expand : taille maximale possible).
- overflow : La gestion du dépassement de contenu à l'intérieur du Stack (clip : masque le contenu, visible : affiche le contenu en débordant).
- clipBehavior : La méthode de découpe des widgets enfants à l'intérieur du Stack.
- children : La liste des widgets enfants à empiler.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              Container(
                width: 200,
                height: 200,
                color: Colors.blue,
              ),
              Container(
                width: 150,
                height: 150,
                color: Colors.green,
              ),
              Container(
                width: 100,
                height: 100,
                color: Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```
---

## Page 18 — Wrap

Comme une `Row`, mais les enfants **passent à la ligne** s'il n'y a plus de place.

Le widget Wrap en Flutter est utilisé pour organiser des widgets enfants dans une ligne ou une colonne qui se replie (wrap) automatiquement lorsqu'il n'y a plus de place disponible dans l'axe principal. Il est idéal pour créer des dispositions dynamiques et fluides, comme des nuages de tags, des listes de boutons, ou des grilles flexibles.

### Points essentiels

- direction : L'axe dans lequel les enfants sont organisés (horizontal ou vertical). La valeur par défaut est Axis.horizontal.
- alignment : Comment les enfants sont alignés dans l'axe principal. Les options incluent WrapAlignment.start, WrapAlignment.end, WrapAlignment.center, WrapAlignment.spaceBetween, WrapAlignment.spaceAround, et WrapAlignment.spaceEvenly.
- spacing : L'espacement horizontal entre les enfants.
- runAlignment : Comment les lignes ou colonnes sont alignées dans l'axe croisé. Les options sont les mêmes que pour alignment.
- runSpacing : L'espacement vertical entre les lignes ou colonnes.
- crossAxisAlignment : Comment les enfants sont alignés dans l'axe croisé. Les options incluent WrapCrossAlignment.start, WrapCrossAlignment.end, et WrapCrossAlignment.center.

### Exemple

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Apprendre les Widgets"),
      ),
      body: Center(
        child: Wrap(
          alignment: WrapAlignment.spaceEvenly,
          children: [
            Container(height: 50, width: 256, color: Colors.purple,),
            Container(height: 50, width: 54, color: Colors.green,),
            Container(height: 50, width: 128, color: Colors.orange,),
            Container(height: 50, width: 312, color: Colors.lightBlueAccent,),
          ],
        ),
      ),
    );
  }
}
```
---

## Page 19 — Divider et SafeArea

`Divider` trace une ligne de séparation. `SafeArea` évite les zones dangereuses (encoche, barre système).

### Divider

Le widget Divider en Flutter est utilisé pour créer une ligne horizontale ou verticale qui divise visuellement des éléments. Il est couramment utilisé pour séparer des sections de contenu, par exemple, dans des listes ou des colonnes.

- height (pour Divider) : La hauteur totale du widget, incluant la ligne et l'espace au-dessus et en dessous.
- thickness : L'épaisseur de la ligne.
- indent : L'espace vide avant le début de la ligne.
- endIndent : L'espace vide après la fin de la ligne.

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de TextSpan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: const Column(
        children: <Widget>[
          Text('Élément 1'),
          Divider(
            color: Colors.black,
            height: 20,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),
          Text('Élément 2'),
          Divider(
            color: Colors.red,
            height: 40,
            thickness: 5,
            indent: 40,
            endIndent: 40,
          ),
          Text('Élément 3'),
        ],
      ),
      ),
    );
  }
}
```
### SafeArea

Le widget SafeArea dans Flutter est utilisé pour s'assurer que son contenu n'entre pas dans les zones de l'écran qui sont obscurcies par des éléments système, comme l'encoche de l'écran, la barre de statut, la barre de navigation ou d'autres "zones sécurisées". Cela permet de créer une mise en page qui s'affiche correctement sur des appareils avec des formes d'écran diverses, telles que les appareils avec des encoches ou des bords incurvés.

- child : Le widget à protéger des zones sécurisées.
- left : Si true, protège le côté gauche.
- top : Si true, protège le côté supérieur.
- right : Si true, protège le côté droit.

```dart
class CupertinoHome extends StatefulWidget {
  const CupertinoHome({super.key});

  @override
  State<StatefulWidget> createState() {
    return CupertinoHomeState();
  }
}

class CupertinoHomeState extends State<CupertinoHome> {

  final Map<int, Widget> segments = const <int, Widget>{
    0: Text('Segment 1'),
    1: Text('Segment 2'),
    2: Text('Segment 3'),
  };

  int currentSegment = 0;


  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text("Les Cupertino"),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: CupertinoSlidingSegmentedControl<int>(
                  children: segments,
                  onValueChanged: (int? newValue) {
                    setState(() {
                      if (newValue != null) {
                        currentSegment = newValue;
                      }
                    });
                  },
                  groupValue: currentSegment,
                  thumbColor: Colors.grey,
                  backgroundColor: Colors.white,
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    'Selected segment: ${currentSegment + 1}',
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),

            ],
          ),
        )
    );
  }
}
```
---

## Page 20 — SingleChildScrollView

Rend son enfant **défilable** quand le contenu dépasse l'écran.

Le widget SingleChildScrollView en Flutter est un widget de mise en page qui permet de faire défiler un seul enfant dans une direction (horizontale ou verticale). Il est utile pour afficher du contenu qui pourrait potentiellement déborder de l'écran de l'appareil.

Le widget SingleChildScrollView prend un seul enfant et l'affiche dans une zone défilante. Si l'enfant est plus grand que la zone disponible, l'utilisateur peut faire défiler l'écran pour voir le contenu entier.

Le widget SingleChildScrollView est particulièrement utile pour les situations suivantes :

Afficher de longs textes qui ne rentrent pas dans l'écran.

Présenter des listes d'éléments qui pourraient s'étendre au-delà de la zone visible.

Créer des interfaces utilisateur réactives qui s'adaptent à différentes tailles d'écran.

### Points essentiels

- scrollDirection : La direction de défilement (par défaut, vertical).
- reverse : Si vrai, inverse la direction de défilement (par défaut, false).
- padding : Le padding intérieur du conteneur défilable.
- primary : Indique si ce widget est le principal, recevant les événements de défilement par défaut (souvent utilisé avec une CustomScrollView).
- physics : Détermine comment le défilement se comporte (par exemple, BouncingScrollPhysics pour un effet de rebond sur iOS).
- controller : Un objet ScrollController pour contrôler le défilement du widget.

### Exemple

```dart
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: List.generate(30, (index) => Container(
              height: 250,
              color: Colors.lightBlueAccent,
              margin: const EdgeInsets.all(16),
            )),
          ),
        ),
      );
  }
}
```

---

## Mini mémo

| Besoin | Widget |
|---|---|
| Racine Material | `MaterialApp` |
| Structure de page | `Scaffold` + `AppBar` |
| Texte | `Text` / `RichText` + `TextStyle` |
| Icône / image | `Icon` / `Image` |
| Carte / avatar | `Card` / `CircleAvatar` |
| Boîte décorée | `Container` + `BoxDecoration` |
| Espacement | `Padding` / `SizedBox` / `Spacer` |
| Vertical / horizontal | `Column` / `Row` / `Wrap` |
| Empilement | `Stack` |
| Scroll | `SingleChildScrollView` |
| Zone sûre | `SafeArea` |

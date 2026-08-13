import 'package:flutter/material.dart';

void main() {
  runApp(const BurgerQueenApp());
}

/// Point d'entrée de l'application Burger Queen.
class BurgerQueenApp extends StatelessWidget {
  const BurgerQueenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Burger Queen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Écran d'accueil — structure prête pour l'exercice de mise en page.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const double _horizontalPadding = 16;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
        ),
        title: const Text(
          'Burger Queen',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              SizedBox(height: 8),
              NearestRestaurantSection(),
              SizedBox(height: 24),
              PromoSection(),
              SizedBox(height: 24),
              BurgersSection(),
              SizedBox(height: 24),
              SidesSection(),
              SizedBox(height: 24),
              DrinksSection(),
              SizedBox(height: 24),
              DessertsSection(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

/// Titre réutilisable pour chaque bloc de l'écran.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Text(
        textAlign: TextAlign.center,
        label,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 113, 85, 0)
        )),
    );
  }
}

/// Section 1 — Restaurant le plus proche + bouton Commander.
class NearestRestaurantSection extends StatelessWidget {
  const NearestRestaurantSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on),
                  const SizedBox(width: 8),
                  const Text('Mon restaurant le plus proche'),
                  const Spacer(),
                  const Text('4 km'),
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {},
                child: const Row(
                  children: [
                    Spacer(),
                    Icon(Icons.touch_app),
                    SizedBox(width: 8),
                    Text('Commander'),
                    Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Section 2 — En ce moment (image + textes promotionnels).
class PromoSection extends StatelessWidget {
  const PromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle('En ce moment'),
        Stack(
          children: [
            Image.asset(
              'assets/images/layer-burger.jpg',
            ),
            const Positioned(
              top: 8,
              left: 0,
              right: 0,
              child: Text(
                'Une petite faim ?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(8), // tous les coins
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 12,
                  ),
                  child: const Text(
                    'Venez personnaliser votre burger',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Widget burger card 
class BurgerCardWithText extends StatelessWidget {
  const BurgerCardWithText(this.title, this.description, this.imageAsset, {super.key});

  final String title;
  final String description;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          SizedBox(
            width: 250,
            height: 250,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageAsset,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: 
              Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 192, 213),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(12))
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Color.fromARGB(255, 96, 38, 23),
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                      ),
                    ),
                    Text(
                      description,
                      textAlign: .center,
                      style: TextStyle(
                        color: Color.fromARGB(255, 96, 38, 23),
                        fontWeight: FontWeight.bold,
                        fontSize: 14
                      ),
                    ),
                  ],
                )
          ),
          )
        ]
      ),
    );
  }
}

/// Widget burger column
class SideItemRow extends StatelessWidget {
  const SideItemRow(this.imageAsset, this.title, {super.key});

  final String imageAsset;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Transform.scale(
          scale: 1.2,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: CircleAvatar(
                radius: 32,
                backgroundImage: AssetImage(imageAsset),
              )
          ),
        ),
        Spacer(),
        Text(title, style: 
          TextStyle(
            fontSize: 16, 
            fontWeight: .bold,
            color: Color.fromARGB(255, 113, 85, 0)
          ))
        ]
    );
  }
}

/// Widget drink card
class DrinkCardWithTitle extends StatelessWidget {
  const DrinkCardWithTitle(this.title, this.imageAsset, {super.key});

  final String title;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Stack(
        children: [
          SizedBox(
            width: 120,
            height: 250,
            child: Image.asset(
                imageAsset,
                fit: BoxFit.cover,
              ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: 
              Text(
                title,
                textAlign: .center,
                style: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                  fontSize: 14
                ),
              )
          ),
        ]
      ),
    );
  }
}

/// Section 3 — Burgers en défilement horizontal.
class BurgersSection extends StatelessWidget {
  const BurgersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SectionTitle('Chaud devant'),
        const Text(
          'Le meilleur de nos burgers à portée de clic',
          style: TextStyle(fontSize: 14, color: Color.fromARGB(255, 113, 85, 0))
        ),
        SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            children: [
              BurgerCardWithText('Twins',
            'Les burgers jumeaux qui font la paire', 'assets/images/twins.jpg'),
            BurgerCardWithText('Big Queen',
            'Pour celles qui portent la couronne à la maison', 'assets/images/big-queen.jpg'),
            BurgerCardWithText('Egg Bacon',
            'Le burger des lève-tôt', 'assets/images/egg-bacon-burger.jpg'),
            BurgerCardWithText('Prince',
              'Le préféré des futurs rois', 'assets/images/prince.jpg'),
            BurgerCardWithText('Cheese',
              'Le classique pour les fans de fromage', 'assets/images/cheese.jpg'),
            
          ])
        ),
      ],
    );
  }
}

/// Section 4 — Accompagnements en défilement vertical.
class SidesSection extends StatelessWidget {
  const SidesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SectionTitle('Accompagnements'),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: EdgeInsets.all(12),
          child: 
            Column(
              children: [
                SideItemRow('assets/images/fries.jpg', 'Frites classiques'),
                Divider(),
                SideItemRow('assets/images/patate-douce.jpg', 'Frites de patate douce'),
                Divider(),
                SideItemRow('assets/images/poutine.jpg', 'Poutine'),
                Divider(),
                SideItemRow('assets/images/potatoes.jpg', 'Potatoes'),
              ]
            )
        )
      ],
    );
  }
}

/// Section 5 — Boissons en défilement horizontal.
class DrinksSection extends StatelessWidget {
  const DrinksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        SectionTitle('Boissons'),
        SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            children: [
              DrinkCardWithTitle("Boisson classique", "assets/images/classic-cola.jpg"),
              DrinkCardWithTitle("Eau gazeuse", "assets/images/sparkling.jpg"),
              DrinkCardWithTitle("A l'orange", "assets/images/orange-soda.jpg"),
              DrinkCardWithTitle("Goût fraise", "assets/images/strawberry-soda.jpg")
            ]
          )
        )
      ],
    );
  }
}

/// Widget dessert row
class DessertRow extends StatelessWidget {
  const DessertRow(this.title1, this.imageAsset1, this.title2, this.imageAsset2, this.taille, {super.key});

  final String title1;
  final String imageAsset1;
  final String title2;
  final String imageAsset2;
  final double? taille;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          children: [
            SizedBox(
              width: taille,
              height: taille,
              child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageAsset1,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child:
                Center(
                  child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  child: 
                    Text(
                      title1,
                      textAlign: .center,
                      style: TextStyle(
                        color: Colors.pink,
                        fontWeight: FontWeight.bold,
                        fontSize: 14
                      ),
                    )
                  )
                )
            ),
          ]
        ),
        SizedBox(width: 16),
        Stack(
          children: [
            SizedBox(
              width: taille,
              height: taille,
              child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imageAsset2,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
              ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child:
                Center(
                  child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  child: 
                    Text(
                      title2,
                      textAlign: .center,
                      style: TextStyle(
                        color: Colors.pink,
                        fontWeight: FontWeight.bold,
                        fontSize: 14
                      ),
                    )
                  )
                )
            )
          ]
        )
      ]
    );
  }
}

/// Section 6 — Desserts en défilement horizontal.
class DessertsSection extends StatelessWidget {
  const DessertsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SectionTitle('La touche sucrée pour finir en beauté'),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DessertRow("Glace Oreo", "assets/images/oreo-ice.jpg", 
              "Crèpe fraise", "assets/images/strawberry-waffle.jpg", 140),
          ],
        ),
        SizedBox(height: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DessertRow("Donut", "assets/images/donut.jpg", 
              "Cupcake", "assets/images/cupcake.jpg", 140)
          ],
        )
      ],
    );
  }
}

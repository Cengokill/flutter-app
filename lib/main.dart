import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp(appTitle: "Les widgets basiques"));
}

class MyApp extends StatelessWidget {
  final String appTitle;
  const MyApp({super.key, required this.appTitle});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appTitle,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      darkTheme: .dark(useMaterial3: true),
      home: MyHomePage(title: appTitle),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text(title),
        leading: const Icon(Icons.home),
        actions: const [Icon(Icons.person), Icon(Icons.access_time)],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(24),
          child: Text("Salut"),
        ),
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
        elevation: 8,
      ),
      body: Column(
        mainAxisAlignment: .spaceEvenly,
        children: [
          const Text("Texte exemple"),
          const Divider(
            height: 28,
            indent: 12,
            endIndent: 12,
            color: Colors.black,
          ),
          const Spacer(flex: 3),
          Container(color: Colors.red, height: 32),
          const Icon(Icons.add_a_photo, color: Colors.orange),
          const Spacer(flex: 2),
        ],
      ),
    );
  }

  Padding customRow({
    required AssetImage image,
    required String texte,
    required Icon icone,
    required BuildContext context,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      child: Row(
        mainAxisSize: .max,
        mainAxisAlignment: .spaceEvenly,
        crossAxisAlignment: .center,
        children: [
          CircleAvatar(radius: 34, backgroundImage: image),
          Text(texte, style: Theme.of(context).textTheme.titleLarge),
          icone,
        ],
      ),
    );
  }
}

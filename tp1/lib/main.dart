import 'package:flutter/material.dart';
import 'package:tp1/PeriodicTableJSON.json.dart';
import 'package:tp1/Widgets/tableauPer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tp1',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePageWithHamburger(title: 'CAL tableau périodique'),
    );
  }
}

class MyHomePageWithHamburger extends StatelessWidget {
  const MyHomePageWithHamburger({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 10),
            Text(title),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Réduction de la hauteur du DrawerHeader
            Container(
              height: 120, // Ajuste cette valeur pour changer la hauteur
              color: Colors.lightBlue,
              child: const Center(
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            ExpansionTile(
              title: const Text('Menu Déroulant'),
              children: [
                ListTile(
                  title: const Text('Élément'),
                  onTap: () {
                    // Action pour Sous-menu 1
                  },
                ),
                ListTile(
                  title: const Text('Ébullition'),
                  onTap: () {
                    // Action pour Sous-menu 2
                  },
                ),
                ListTile(
                  title: const Text('Fusion'),
                  onTap: () {
                    // Action pour Sous-menu 3
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: TableView(
        jsonTablePer: jsonTablePer,
      ),
    );
  }
}

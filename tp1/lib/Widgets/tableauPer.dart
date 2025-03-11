import 'package:flutter/material.dart';
import 'package:tp1/Widgets/elementChim.dart';

class ElementChimiqueWidget extends StatelessWidget {
  final ElementChimique element;

  const ElementChimiqueWidget({Key? key, required this.element})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color? backgroundColor;

    // Appliquer la couleur de fond en fonction du cpkHex ou une couleur par défaut
    if (element.cpkHex != null && element.cpkHex!.isNotEmpty) {
      try {
        backgroundColor = Color(int.parse('0xFF${element.cpkHex}'));
      } catch (e) {
        backgroundColor = Colors.blueGrey; // Couleur par défaut en cas d'erreur
      }
    }

    return Container(
      width: 80.0, // Largeur fixe
      height: 80.0, // Hauteur fixe pour maintenir la forme carrée
      margin: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: backgroundColor ??
            Colors.blueGrey, // Couleur par défaut si aucune n'est fournie
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              element.numeroAtomique.toStringAsFixed(0),
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
            Text(
              element.symbole,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            Text(
              element.nom,
              style: TextStyle(fontSize: 10, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class TableView extends StatelessWidget {
  final String jsonTablePer;

  TableView({required this.jsonTablePer});

  @override
  Widget build(BuildContext context) {
    // Parse le JSON pour obtenir la liste des éléments chimiques
    final elements = ElementChimique.fromJsonList(jsonTablePer);

    return Scaffold(
      appBar: AppBar(
        title: Text('Tableau Périodique'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Calcul dynamique du nombre d'éléments visibles sur l'écran
            return SingleChildScrollView(
              scrollDirection:
                  Axis.horizontal, // Permet le défilement horizontal
              child: Row(
                children: elements.map((element) {
                  return ElementChimiqueWidget(element: element);
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:tp1/Widgets/elementChim.dart';

class ElementChimiqueWidget extends StatelessWidget {
  final ElementChimique element;
  final double cellHeight;
  final double cellWidth;
  final List<ElementChimique> elements;

  const ElementChimiqueWidget(
      {Key? key,
      required this.element,
      required this.cellHeight,
      required this.cellWidth,
      required this.elements})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color? backgroundColor;

    if (element.cpkHex != null && element.cpkHex!.isNotEmpty) {
      try {
        backgroundColor = Color(int.parse('0xFF${element.cpkHex}'));
      } catch (e) {
        backgroundColor = Colors.blueGrey;
      }
    }

    return Positioned(
      top: (element.ypos - 1) * cellHeight,
      left: (element.xpos - 1) * cellWidth,
      child: InkWell(
        onTap: () {
          // Ouvrir un Dialog pour afficher les informations complètes de l'élément
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(element.nom),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Symbole: ${element.symbole}'),
                    Text(
                        'Masse Atomique: ${element.masseAtomique != null ? element.masseAtomique!.toStringAsFixed(2) : 'N/A'}'),
                    Text(
                        'Point de Fusion: ${element.melt != null ? element.melt! : 'N/A'}'),
                    Text(
                        'Point d\'ébullition: ${element.boil != null ? element.boil! : 'N/A'}'),
                    Text('Catégorie: ${element.category ?? 'N/A'}'),
                    Text('Phase: ${element.phase ?? 'N/A'}'),
                    Text('Découvert par: ${element.discoveredBy ?? 'Inconnu'}'),
                    Text(
                        'Description: ${element.description ?? 'Aucune description'}'),
                    Text('Fait: ${element.fait ?? 'Inconnu'}'),
                    // Ajouter la Row avec tous les éléments et permettre le défilement horizontal
                    SizedBox(height: 20), // Espacement avant la Row
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: elements.map((e) {
                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              children: [
                                Text(e.symbole,
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                Text(e.nom),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        child: Container(
          width: cellWidth,
          height: cellHeight,
          margin: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.blueGrey,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 4.0,
                left: 4.0,
                child: Text(
                  element.numeroAtomique.toStringAsFixed(0),
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
              ),
              Positioned(
                top: 4.0,
                right: 4.0,
                child: Text(
                  element.masseAtomique != null
                      ? element.masseAtomique!.toStringAsFixed(2)
                      : '',
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      element.symbole,
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    Text(
                      element.nom,
                      style: TextStyle(fontSize: 10, color: Colors.black),
                    ),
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

class TableView extends StatelessWidget {
  final String jsonTablePer;

  TableView({required this.jsonTablePer});

  @override
  Widget build(BuildContext context) {
    final elements = ElementChimique.fromJsonList(jsonTablePer);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Tableau Périodique'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double cellHeight = constraints.maxHeight /
              10; // Diviser l'espace vertical par 10 lignes
          double cellWidth = 80.0; // Largeur fixe pour chaque élément

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              width: cellWidth * 18,
              height: constraints.maxHeight,
              child: Stack(
                children: elements.map((element) {
                  return ElementChimiqueWidget(
                    element: element,
                    cellHeight: cellHeight,
                    cellWidth: cellWidth,
                    elements:
                        elements, // Passer les éléments pour l'affichage dans la Row
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:tp1/Widgets/elementChim.dart';

class ElementChimiqueWidget extends StatelessWidget {
  final ElementChimique element;
  final double cellHeight;
  final double cellWidth;
  final List<ElementChimique> elements;

  const ElementChimiqueWidget(
      {super.key,
      required this.element,
      required this.cellHeight,
      required this.cellWidth,
      required this.elements});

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
          ElementChimique selectedElement = element;

          showDialog(
            context: context,
            builder: (context) => StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(selectedElement.nom),
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                  content: SizedBox(
                    width: 300,
                    height: 400,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 100,
                            child: PageView.builder(
                              controller: PageController(
                                initialPage: elements.indexOf(selectedElement),
                              ),
                              scrollDirection: Axis.horizontal,
                              itemCount: elements.length,
                              itemBuilder: (context, index) {
                                ElementChimique element = elements[index];
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedElement = element;
                                    });
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Column(
                                      children: [
                                        Text(element.symbole,
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold)),
                                        Text(element.nom),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                          Text('Symbole: ${selectedElement.symbole}'),
                          Text(
                              'Masse Atomique: ${selectedElement.masseAtomique != null ? selectedElement.masseAtomique!.toStringAsFixed(2) : 'N/A'}'),
                          Text(
                              'Point de Fusion: ${selectedElement.melt ?? 'N/A'}'),
                          Text(
                              'Point d\'ébullition: ${selectedElement.boil ?? 'N/A'}'),
                          Text(
                              'Catégorie: ${selectedElement.category ?? 'N/A'}'),
                          Text('Phase: ${selectedElement.phase ?? 'N/A'}'),
                          Text(
                              'Découvert par: ${selectedElement.discoveredBy ?? 'Inconnu'}'),
                          Text(
                              'Description: ${selectedElement.description ?? 'Aucune description'}'),
                          Text('Fait: ${selectedElement.fait ?? 'Inconnu'}',
                              style: TextStyle(fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
        child: Container(
          width: cellWidth,
          height:
              cellHeight, // Hauteur égale à largeur pour des cellules carrées
          margin: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.blueGrey,
            // Suppression du BorderRadius pour avoir des coins pointus
            borderRadius: BorderRadius.zero, // Coins pointus
            border: Border.all(
              color: Colors.black, // Couleur de la bordure
              width: 1.0, // Largeur de la bordure
            ),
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
                        elements, // Passer les éléments pour l'affichage dans le carrousel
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

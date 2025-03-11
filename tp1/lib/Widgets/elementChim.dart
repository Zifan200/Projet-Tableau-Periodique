import 'dart:convert';

class ElementChimique {
  final double numeroAtomique;
  final String symbole;
  final String nom;
  final String? cpkHex;

  // Constructeur de la classe
  ElementChimique({
    required this.numeroAtomique,
    required this.symbole,
    required this.nom,
    this.cpkHex,
  });

  // Fonction pour parser un élément chimique à partir du JSON
  factory ElementChimique.fromJson(Map<String, dynamic> json) {
    return ElementChimique(
      numeroAtomique: (json['number'] as int).toDouble(),
      symbole: json['symbol'],
      nom: json['name'],
      cpkHex: json['cpk-hex'],
    );
  }

  // Fonction pour parser le JSON et extraire la liste des éléments chimiques
  static List<ElementChimique> fromJsonList(String jsonString) {
    final Map<String, dynamic> data = jsonDecode(jsonString);
    final List<dynamic> elementsJson = data['elements'];
    return elementsJson.map((json) => ElementChimique.fromJson(json)).toList();
  }
}

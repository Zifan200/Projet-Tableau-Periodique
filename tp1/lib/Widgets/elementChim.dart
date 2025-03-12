import 'dart:convert';

class ElementChimique {
  final double numeroAtomique;
  final String symbole;
  final String nom;
  final String? cpkHex;
  final double? masseAtomique;
  final int xpos;
  final int ypos;
  final double? boil;
  final double? melt;
  final String? category;
  final String? phase;
  final String? discoveredBy;
  final String? description;
  final String? fait; // Ajout de la propriété 'fait'

  ElementChimique({
    required this.numeroAtomique,
    required this.symbole,
    required this.nom,
    this.cpkHex,
    this.masseAtomique,
    required this.xpos,
    required this.ypos,
    this.boil,
    this.melt,
    this.category,
    this.phase,
    this.discoveredBy,
    this.description,
    this.fait, // Ajout dans le constructeur
  });

  factory ElementChimique.fromJson(Map<String, dynamic> json) {
    return ElementChimique(
      numeroAtomique: (json['number'] as int).toDouble(),
      symbole: json['symbol'],
      nom: json['name'],
      cpkHex: json['cpk-hex'],
      masseAtomique: json['atomic_mass'] != null
          ? (json['atomic_mass'] as num).toDouble()
          : null,
      xpos: json['xpos'] ?? 0,
      ypos: json['ypos'] ?? 0,
      boil: json['boil'] != null ? (json['boil'] as num).toDouble() : null,
      melt: json['melt'] != null ? (json['melt'] as num).toDouble() : null,
      category: json['category'],
      phase: json['phase'],
      discoveredBy: json['discovered_by'],
      description: json['description'],
      fait: json['fait'], // Récupération de la valeur "fait" du JSON
    );
  }

  static List<ElementChimique> fromJsonList(String jsonString) {
    final Map<String, dynamic> data = jsonDecode(jsonString);
    final List<dynamic> elementsJson = data['elements'];
    return elementsJson.map((json) => ElementChimique.fromJson(json)).toList();
  }
}

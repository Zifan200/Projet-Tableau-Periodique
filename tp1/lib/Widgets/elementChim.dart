import 'dart:convert';

class ElementChimique {
  final double numeroAtomique;
  final String symbole;
  final String nom;
  final String? cpkHex;
  final double? masseAtomique;
  final int xpos;
  final int ypos;
  final int wxpos;
  final int wypos;
  final double? boil;
  final double? melt;
  final String? category;
  final String? phase;
  final String? discoveredBy;
  final String? description;
  final String? fait;

  ElementChimique({
    required this.numeroAtomique,
    required this.symbole,
    required this.nom,
    this.cpkHex,
    this.masseAtomique,
    required this.xpos,
    required this.ypos,
    required this.wxpos,
    required this.wypos,
    this.boil,
    this.melt,
    this.category,
    this.phase,
    this.discoveredBy,
    this.description,
    this.fait,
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
      wxpos: json['wxpos'] ?? 0,
      wypos: json['wypos'] ?? 0,
      boil: json['boil'] != null ? (json['boil'] as num).toDouble() : null,
      melt: json['melt'] != null ? (json['melt'] as num).toDouble() : null,
      category: json['category'],
      phase: json['phase'],
      discoveredBy: json['discovered_by'],
      description: json['description'],
      fait: json['fait'],
    );
  }

  static List<ElementChimique> fromJsonList(String jsonString) {
    final Map<String, dynamic> data = jsonDecode(jsonString);
    final List<dynamic> elementsJson = data['elements'];
    return elementsJson.map((json) => ElementChimique.fromJson(json)).toList();
  }
}

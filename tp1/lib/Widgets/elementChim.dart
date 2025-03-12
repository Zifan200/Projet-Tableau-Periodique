import 'dart:convert';

class ElementChimique {
  final double numeroAtomique;
  final String symbole;
  final String nom;
  final String? cpkHex;
  final double? masseAtomique;
  final int xpos;
  final int ypos;

  ElementChimique({
    required this.numeroAtomique,
    required this.symbole,
    required this.nom,
    this.cpkHex,
    this.masseAtomique,
    required this.xpos,
    required this.ypos,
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
    );
  }

  static List<ElementChimique> fromJsonList(String jsonString) {
    final Map<String, dynamic> data = jsonDecode(jsonString);
    final List<dynamic> elementsJson = data['elements'];
    return elementsJson.map((json) => ElementChimique.fromJson(json)).toList();
  }
}

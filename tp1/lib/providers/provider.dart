import 'package:flutter/material.dart';

class ModeProvider extends ChangeNotifier {
  bool _normal = true;
  bool _ebullition = false;
  bool _fusion = false;
  double _sliderValue = 0;

  bool get normal => _normal;
  bool get ebullition => _ebullition;
  bool get fusion => _fusion;
  double get sliderValue => _sliderValue;

  void setNormal() {
    _normal = true;
    _ebullition = false;
    _fusion = false;
    notifyListeners();
  }

  void setEbullition() {
    _normal = false;
    _ebullition = true;
    _fusion = false;
    notifyListeners();
  }

  void setFusion() {
    _normal = false;
    _ebullition = false;
    _fusion = true;
    notifyListeners();
  }

  // Méthode pour mettre à jour la valeur du slider
  void setSliderValue(double value) {
    _sliderValue = value;
    notifyListeners();
  }
}

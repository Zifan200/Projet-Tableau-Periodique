import 'package:flutter/material.dart';

class ModeProvider extends ChangeNotifier {
  bool _normal = true;
  bool _ebullition = false;
  bool _fusion = false;
  double _sliderValue = 0;
  bool _portrait = true;

  bool get normal => _normal;
  bool get ebullition => _ebullition;
  bool get fusion => _fusion;
  double get sliderValue => _sliderValue;
  bool get portrait => _portrait;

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

  void setPortrait() {
    _portrait = true;
    notifyListeners();
  }

  void setLandscape() {
    _portrait = false;
    notifyListeners();
  }

  // Méthode pour mettre à jour la valeur du slider
  void setSliderValue(double value) {
    _sliderValue = value;
    notifyListeners();
  }
}

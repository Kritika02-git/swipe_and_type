import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class swipeProvider extends ChangeNotifier{

  double _scaleCross = 1;

  double get scaleCross => _scaleCross;

  set scaleCross(double value) {
    _scaleCross = value;
    notifyListeners();
  }

  double _scaleCheck = 1;

  double get scaleCheck => _scaleCheck;

  set scaleCheck(double value) {
    _scaleCheck = value;
    notifyListeners();
  }

  double _scaleStar = 1;

  double get scaleStar => _scaleStar;

  set scaleStar(double value) {
    _scaleStar = value;
    notifyListeners();
  }

  Color _starColor = Colors.black;

  Color get starColor => _starColor;

  set starColor(Color value) {
    _starColor = value;
    notifyListeners();
  }

  bool _cardsThere = true;

  bool get cardsThere => _cardsThere;

  set cardsThere(bool value) {
    _cardsThere = value;
    notifyListeners();
  }

  int _count = 0;

  int get count => _count;

  set count(int value) {
    _count = value;
    notifyListeners();
  }


}
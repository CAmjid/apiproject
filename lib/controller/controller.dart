import 'package:flutter/material.dart';

class Controller extends ChangeNotifier {
  int _selectedindex = 0;

  int get selecteindex => _selectedindex;

  void changeData(int value) {
    _selectedindex = value;
    notifyListeners();
  }
}

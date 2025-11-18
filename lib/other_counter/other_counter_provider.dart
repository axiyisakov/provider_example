import 'package:flutter/material.dart';

class OtherCounterProvider with ChangeNotifier {
  int otherCounter;
  String otherName;
  OtherCounterProvider() : otherCounter = 0, otherName = 'zero';
  void increment() {
    otherCounter++;
    otherName = 'otherIncrement';
    notifyListeners();
  }

  void decrement() {
    otherCounter--;
    otherName = 'otherDecrement';
    notifyListeners();
  }
}

import 'package:flutter/material.dart';

class CounterProvider with ChangeNotifier {
  int counter;
  String name;

  CounterProvider() : counter = 0, name = 'zero';

  void increment() {
    counter++;
    name = 'increment';
    notifyListeners();
  }

  void decrement() {
    counter--;
    name = 'decrement';
    notifyListeners();
  }
}

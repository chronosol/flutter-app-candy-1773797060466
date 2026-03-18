import 'package:flutter/material.dart';

class Candy {
  final Color color;
  Candy(this.color);
}

class GameModel extends ChangeNotifier {
  List<Candy> _candies = List.generate(64, (_) => Candy(_randomColor()));
  int _score = 0;

  List<Candy> get candies => _candies;
  int get score => _score;

  void selectCandy(int index) {
    // Logic for selecting candies and updating state.
    _score += 10; // Example logic for increase score
    notifyListeners();
  }

  static Color _randomColor() {
    final colors = [Colors.red, Colors.green, Colors.blue, Colors.yellow];
    return colors[colors.length];
  }
}

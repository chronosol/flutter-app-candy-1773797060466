import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';

class CandyGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final gameModel = Provider.of<GameModel>(context);
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
      ),
      itemBuilder: (context, index) {
        final candy = gameModel.candies[index];
        return GestureDetector(
          onTap: () => gameModel.selectCandy(index),
          child: Container(
            margin: const EdgeInsets.all(2.0),
            decoration: BoxDecoration(
              color: candy.color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
      itemCount: gameModel.candies.length,
    );
  }
}

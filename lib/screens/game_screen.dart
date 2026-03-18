import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_model.dart';
import '../widgets/candy_grid.dart';

class GameScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Candy Crush Clone'),
      ),
      body: Consumer<GameModel>(
        builder: (_, gameModel, __) => Column(
          children: [
            Expanded(child: CandyGrid()),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Score: \
${gameModel.score}', style: TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ),
    );
  }
}

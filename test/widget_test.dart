import 'package:flutter_test/flutter_test.dart';
import 'package:pixel_snake_2p/states/player.dart';
import 'package:pixel_snake_2p/widgets/buttons.dart';
import 'package:pixel_snake_2p/widgets/grid_builder.dart';
import 'package:flutter/material.dart' hide Stack;
import 'package:pixel_snake_2p/states/stack.dart';

void main() {
  Player createPlayer(int no) {
    final stack = Stack<int>();
    if(no==1){
    stack.push(11);
    }else{
      stack.push(132);
    }
    // initial position

    return Player(
      playerNo: no,
      point: 13,
      steps: 2,
      powers: 1,
      stack: stack,
    );
  }


  testWidgets('Player moves UP and steps decrease', (tester) async {
    final player1 = createPlayer(1);
    final player2 = createPlayer(2);

    GameState.turn = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: GridBuilder(
          player1: player1,
          player2: player2, changeBackGroundColor: () {  },
        ),
      ),
    );

    final state =
    tester.state<GridBuilderState>(find.byType(GridBuilder));

    state.movePlayer(Direction.up, 1);
    await tester.pump();

    expect(player1.point, 1); // 13 - 12
    expect(player1.steps, 1);
  });

  testWidgets('Stack updates after move', (tester) async {
    final player1 = createPlayer(1);
    final player2 = createPlayer(2);

    GameState.turn = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: GridBuilder(
          player1: player1,
          player2: player2, changeBackGroundColor: () {  },
        ),
      ),
    );

    final state =
    tester.state<GridBuilderState>(find.byType(GridBuilder));

    state.movePlayer(Direction.right, 1);
    await tester.pump();

    expect(player1.stack.isEmpty, false);
    expect(player1.stack.pop(), player1.point);
  });

  testWidgets('Turn switches only when steps reach zero', (tester) async {
    final player1 = createPlayer(1);
    final player2 = createPlayer(2);

    player1.steps = 1;
    GameState.turn = 1;

    await tester.pumpWidget(
      MaterialApp(
        home: GridBuilder(
          player1: player1,
          player2: player2, changeBackGroundColor: () {  },
        ),
      ),
    );

    final state =
    tester.state<GridBuilderState>(find.byType(GridBuilder));

    state.movePlayer(Direction.up, 1);
    await tester.pump();

    expect(player1.steps, 0);
    expect(GameState.turn, 2);
  });

  testWidgets('Move ignored if not player turn', (tester) async {
    final player1 = createPlayer(1);
    final player2 = createPlayer(2);

    GameState.turn = 2;

    await tester.pumpWidget(
      MaterialApp(
        home: GridBuilder(
          player1: player1,
          player2: player2, changeBackGroundColor: () {  },
        ),
      ),
    );

    final state =
    tester.state<GridBuilderState>(find.byType(GridBuilder));

    state.movePlayer(Direction.up, 1);
    await tester.pump();

    expect(player1.point, 13);
    expect(player1.steps, 2);
  });
}
import 'dart:math';
import 'package:flutter/material.dart';
import '../keys.dart';
import '../states/player.dart';
import 'grid_builder.dart';

class GameState {
  static int turn = 2;
}

class Buttons extends StatefulWidget {
  final Player player;
  const Buttons({
    required this.player,
    super.key,
  });

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {

  // void changeColor(int point) {
  //   gridBuilderKey.currentState?.changeColor(point, widget.player.playerNo);
  // }

  // void decreaseSteps() {
  //   if (widget.player.steps <= 0) return;
  //
  //   final wasLastStep = widget.player.steps==1;
  //
  //   if (widget.player.playerNo == 1) {
  //     stepKey1.currentState?.decreaseSteps();
  //   } else {
  //     stepKey2.currentState?.decreaseSteps();
  //   }

    // if(wasLastStep){
    //   GameState.turn= GameState.turn==1 ? 2 : 1;
    //   widget.changeBackGroundColor();
    // }
  //}

  void increaseSteps() {
    print("Increase step(plus) is pressed");
    if (widget.player.playerNo == GameState.turn && widget.player.steps == 0) {
      int x = Random().nextInt(5) + 1;
      if (widget.player.playerNo == 1) {
        stepKey1.currentState?.increaseSteps(x);
      } else {
        stepKey2.currentState?.increaseSteps(x);
      }
      print("For player " + widget.player.playerNo.toString() + " steps increased " + x.toString());
    }

  }

  void up() {
    print("Button up is pressed");
    gridBuilderKey.currentState?.movePlayer(Direction.up, widget.player.playerNo);
  }

  void down() {
    gridBuilderKey.currentState?.movePlayer(Direction.down, widget.player.playerNo);
  }

  void left() {
    gridBuilderKey.currentState?.movePlayer(Direction.left, widget.player.playerNo);
  }

  void right() {
    gridBuilderKey.currentState?.movePlayer(Direction.right , widget.player.playerNo);
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: EdgeInsets.zero,
      crossAxisCount: 3,

      // mainAxisSpacing: 10,
      // crossAxisSpacing: 10,
      children: [
        //1
        Container(color: Colors.transparent),

        //2 UP
        ElevatedButton(
            onPressed: () {
              up();
            },
            style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              padding: EdgeInsets.zero,
              elevation: 4,
            ),
              child:Transform.rotate(
                angle: -3.14159/2,
                child: CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage(
                    'assets/images/arrow.png',
                  ),
              ),
              ),
         ),

        //3
        Container(color: Colors.transparent),

        //4 Left
        ElevatedButton(
          onPressed: () {
            left();
          },
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            elevation: 4,
          ),
          child:Transform.rotate(
            angle: -3.14159,
            child: CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage(
                'assets/images/arrow.png',
              ),
            ),
          ),
        ),

        //5 IncreaseSteps
        ElevatedButton(
          onPressed: () {
            print("Button plus is pressed");
            increaseSteps();
          },
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            elevation: 4,
          ),
          child:Transform.rotate(
            angle:0,
            child: CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage(
                'assets/images/add.png',
              ),
            ),
          ),
        ),

        //6 Right
        ElevatedButton(
          onPressed: () {
            right();
          },
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            elevation: 4,
          ),
          child:Transform.rotate(
            angle: 0,
            child: CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage(
                'assets/images/arrow.png',
              ),
            ),
          ),
        ),

        //7
        Container(color: Colors.transparent),

        //8 Down
        ElevatedButton(
          onPressed: () {
            down();
          },
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            elevation: 4,
          ),
          child:Transform.rotate(
            angle: 3.14159/2,
            child: CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage(
                'assets/images/arrow.png',
              ),
            ),
          ),
        ),

        //9
        Container(color: Colors.transparent),

      ],
    );
  }
}

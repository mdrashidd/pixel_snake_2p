import 'package:flutter/material.dart';
import 'package:pixel_snake_2p/keys.dart';
import 'package:pixel_snake_2p/widgets/field.dart';
import 'dart:math';
import '../pages/home_page.dart';
import '../states/player.dart';
import 'buttons.dart';

class GridTiles {
  final int id;
  int owner;
  int power;
  Color color;
  bool isSelected;
  int home;

  GridTiles({
    required this.id,
    required this.owner,
    required this.power,
    required this.color,
    required this.isSelected,
    required this.home,
  });
}

class GridBuilder extends StatefulWidget {
  final Player player1;
  final Player player2;
  final VoidCallback changeBackGroundColor;
  const GridBuilder({required this.player1, required this.player2,required this.changeBackGroundColor, super.key});

  @override
  State<GridBuilder> createState() => GridBuilderState();
}

class GridBuilderState extends State<GridBuilder> {
  late List<GridTiles> tiles;
  late Set<int> powers;
  int noOfTiles = 144;

  @override
  void initState() {
    super.initState();
    powers = _generatePower();
    tiles = _generateGrid(powers);
  }

  bool ispower(int index) => powers.contains(index);

  Set<int> _generatePower() {
    Set<int> p = {};
    Random random = Random();
    while (p.length < 5) {
      int x = random.nextInt(noOfTiles);
      if (x != 11 && x != 132) {
        p.add(x);
      }
    }
    print("Power Generated" + p.toString());
    return p;
  }

  List<GridTiles> _generateGrid(Set<int> power) {
    return List.generate(noOfTiles, (index) {
      if (powers.contains(index)) {
        return GridTiles(

          id: index,
          owner: 0,
          power: 1,
          color: Colors.yellow.shade200,
          isSelected: false,
          home: 0,

        );
      } else if (index == 11 || index == 132) {
        return GridTiles(
          id: index,
          owner: 0,
          power: 0,
          color: index == 11 ? Colors.red : Colors.blue,
          isSelected: false,
          home: index == 11 ? 1 : 2,
        );
      } else {
        return GridTiles(
          id: index,
          owner: 0,
          power: 0,
          color: Colors.green.withValues(alpha: 0),
          isSelected: false,
          home: 0,
        );
      }
    });
  }

  int _nextPoint(Direction dir, int point){
    switch(dir){
      case Direction.up:
        return point >= 12 ? point-12 : point;
      case Direction.down:
        return point < noOfTiles - 12 ? point + 12 : point;
      case Direction.left:
        return point % 12 != 0 ? point - 1 : point;
      case Direction.right:
        return (point + 1) % 12 != 0 ? point + 1 : point;

    }
  }

  void movePlayer(Direction dir, int playerNo) {
    print("Inside movePlauer for "+ dir.toString());
    final player = playerNo == 1 ? widget.player1 : widget.player2;
    if (GameState.turn != playerNo || player.steps == 0) return;
    print("Found player "+ player.toString());

    int nextPoint = _nextPoint(dir, player.point);

    if(nextPoint == player.point) return;

      player.point=nextPoint;
      player.stack.push(nextPoint);


      setState(() {
        print("Inside set state for movePlayer");
        if(powers.contains(player.point)){
          print("Found power");
          powers.remove(player.point);
          if(playerNo==1){
            powerKey1.currentState?.increasePower();
          }else{
            powerKey2.currentState?.increasePower();
          }
          print("Power increased and removed from set");
        }
          changeColor(player.point, playerNo);
        print("Color changed");
        if(playerNo==1){
          stepKey1.currentState?.decreaseSteps();
        }else{
          stepKey2.currentState?.decreaseSteps();
        }
        print("Player step is decreases");

          if (player.steps <= 0) {
            print("Changing game turn");
            GameState.turn = GameState.turn == 1 ? 2 : 1;
            widget.changeBackGroundColor();
          }
        });
  }


  void changeColor(int i, int a) {//i=point a=player number
    Color color = a == 1 ? Colors.red : Colors.blue;
    bool win = false;

    setState(() {
      // if a==1 player1 is calling to change
      // if a==2 player2 is calling to change
      // if any player is calling it can be same color opposite color or free(green) color
      // if same color empty opposition till point and make the head clip
      // if oppositions color empty opposition till point and 5 more steps back and make head clip
      // if free color color the pre to it and add head to the peek
      // so main objective here is who is calling


      late List<int> list = [];
      if (tiles[i].color != Colors.green.withValues(alpha: 0) && tiles[i].color != Colors.blueGrey && tiles[i].color!=Colors.yellow.shade200) {
        int sw = 0;
        if (color == tiles[i].color) sw = a == 1 ? 1 : 2; //self bite
        if (color != tiles[i].color) sw = a == 1 ? 4 : 3; //4=2 3=1  opp bite
        if (sw == 1) {
          tiles[widget.player1.stack.pop()].color = Colors.green.withValues(alpha: 0);
        }

        if (sw == 2) {
          tiles[widget.player2.stack.pop()].color = Colors.green.withValues(alpha: 0);
        }

        if(sw==1 || sw==3) {
          while (!widget.player1.stack.isEmpty &&
              widget.player1.stack.peek() != i) {
            list.add(widget.player1.stack.pop());
          }
        }

        if(sw==2 || sw==4){
            while (!widget.player2.stack.isEmpty &&
                widget.player2.stack.peek() != i) {
              list.add(widget.player2.stack.pop());
            }
        }

        if (sw == 3) {
          if (widget.player1.stack.isEmpty) widget.player1.stack.push(11);
          if (widget.player1.powers > 1) {
            powerKey1.currentState?.decreasePower();
           // powerKey1.currentState?.decreasePower();
            for (int iterator = 0; iterator < 5; iterator++) {
              if (widget.player1.stack.peek() != 11) {
                list.add(widget.player1.stack.pop());
              }
            }
          } else {
            while (widget.player1.stack.peek() != 11) {
              list.add(widget.player1.stack.pop());
            }
          }
        }

        if (sw == 4) {
          if (widget.player2.stack.isEmpty) widget.player2.stack.push(132);

          if (widget.player2.powers > 1) {
            powerKey2.currentState?.decreasePower();
            //powerKey2.currentState?.decreasePower();
            for (int iterator = 0; iterator < 5; iterator++) {
              if (widget.player2.stack.peek() != 132) {
                list.add(widget.player2.stack.pop());
              }
            }
          } else {
            while (widget.player2.stack.peek() != 132) {
              list.add(widget.player2.stack.pop());
            }
          }
        }
      }

      print("List to remove from stack  $list");
      for (int v in list) {
        if (v == 11 || v == 132) continue;
        tiles[v].color = Colors.green.withValues(alpha: 0);
      }

      widget.player1.point = widget.player1.stack.peek();
      widget.player2.point = widget.player2.stack.peek();

      tiles[i].color = color;

      win = checkWinCondition(i, color);
    });

    if (win) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: color,
          content: Text(
            color == Colors.blue ? "Blue Wins" : "Red Wins",
            style: const TextStyle(color: Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomePage(key: UniqueKey()),
                  ),
                );
              },
              child: const Text("Restart"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/splashpage');
              },
              child: const Text("Go Back"),
            ),
          ],
        ),
      );
    }

  }

  bool checkWinCondition(int i, Color color) {
    if (color == Colors.blue && [8, 11, 20, 32, 45, 58, 59].contains(i)) {
      return true;
    }

    if (color == Colors.red && [96, 97, 98, 111, 123, 135, 132].contains(i)) {
      return true;
    }

    return false;
  }




  @override
  Widget build(BuildContext context) {
    int crossAxis = sqrt(tiles.length).round();
    if (crossAxis <= 0) crossAxis = 12;
    print("tiles length " + tiles.length.toString());

    return Stack(
      children: [
        GridView.builder(
          padding: EdgeInsets.zero,
          itemCount: tiles.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxis,
          ),
          itemBuilder: (context, index) {

            if(ispower(index)){
              return ClipPath(
                clipper: PowerClipper(),
                 child:  Container(
                    color: tiles[index].color,
                    //child: Text(index.toString(), style: TextStyle(fontSize: 10),),
                  ),
              );
            }else {
              return Container(
                color: tiles[index].color,
              );
            }
          },
        ),
       Field(),
      ],
    );
  }
}

enum Direction {
  up,
  down,
  left,
  right,
}

class PowerClipper extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    Path path=Path();
    path.lineTo(size.width*0.75, 0);
    path.lineTo(size.width*0.25, size.height*0.55);
    path.lineTo(size.width*0.45, size.height*0.55);
    path.lineTo(size.width*0.25, size.height );
    path.lineTo(size.width*0.65, size.height*0.45);
    path.lineTo(size.width*0.55, size.height*0.45);
    path.lineTo(size.width*0.75, 0);
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}




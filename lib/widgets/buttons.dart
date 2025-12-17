import 'dart:math';
import 'package:flutter/material.dart';
import '../keys.dart';
import '../states/player.dart';

class GameState{
  static int turn=2;
}


class Buttons extends StatefulWidget {
  final Player player;
  final VoidCallback changeBackGroundColor;
  const Buttons({required this.changeBackGroundColor,required this.player,super.key});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {

  void changeTurn(){
    print("Inside Change Turn");
    if(widget.player.steps==0){
      print("Turn before "+GameState.turn.toString());
      GameState.turn= GameState.turn==1?2:1;
      widget.changeBackGroundColor();
      print("Turn after "+GameState.turn.toString());
    }
  }
  void changeColor(int point){
    print("Inside Change Color");
    gridBuilderKey.currentState?.changeColor(point, widget.player.playerNo);
  }
  void increasePower(){
   bool? power = gridBuilderKey.currentState?.increasePower(widget.player.point);
   if(power??false){
     if(widget.player.playerNo==1)
     powerKey1.currentState?.increasePower();
     else
       powerKey2.currentState?.increasePower();
   }
  }

  void decreasePower(){
    widget.player.powers>1 && widget.player.playerNo==1 ? powerKey1.currentState?.decreasePower() : powerKey2.currentState?.decreasePower();
  }

  void up(){
   // print("Insite UP");
    if(widget.player.point>=0 && widget.player.point<=11) return;
   // print("Player No and turn "+widget.player.playerNo.toString() +" "+ widget.player.turn.toString());
    if(GameState.turn!=widget.player.playerNo || widget.player.steps==0) return;

    setState(() {
  //    print("Inside UP setState");
      widget.player.point-=12;
      widget.player.stack.push(widget.player.point);
      increasePower();
      decreaseSteps();
      changeColor(widget.player.point);
      changeTurn();
    });
  }

  void down(){
    print("Inside Down");
    if(widget.player.point>=132 && widget.player.point<=143) return;
    if(GameState.turn!=widget.player.playerNo || widget.player.steps==0 ) return;
    setState(() {
      print("Inside UP setState");
      widget.player.point+=12;
      widget.player.stack.push(widget.player.point);
      increasePower();
      decreaseSteps();
      changeColor(widget.player.point);
      changeTurn();
    });
  }

  void left(){
    print("Insite UP");
    if([0,12,24,36,48,60,72,84,96,108,120,132].contains(widget.player.point)) return;
    if(GameState.turn!=widget.player.playerNo || widget.player.steps==0 ) return;

    setState(() {
      print("Inside UP setState");
      widget.player.point-=1;
      widget.player.stack.push(widget.player.point);
      increasePower();
      decreaseSteps();
      changeColor(widget.player.point);
      changeTurn();
    });
  }

  void right(){
    print("Insite UP");
    if([11,23,35,47,59,71,83,95,107,119,131,143].contains(widget.player.point)) return;
    if(GameState.turn!=widget.player.playerNo || widget.player.steps==0 ) return;

    setState(() {
      print("Inside UP setState");
      widget.player.point+=1;
      widget.player.stack.push(widget.player.point);
      increasePower();
      decreaseSteps();
      changeColor(widget.player.point);
      changeTurn();
    });
  }



  void increaseSteps(){
    print("Player "+widget.player.playerNo.toString()+" "+widget.player.stack.getValues());
    print("Inside Increase Steps");
    print("P No, P turn , P Step "+ widget.player.playerNo.toString() +" "+GameState.turn.toString() +" "+ widget.player.steps.toString());
    if(widget.player.playerNo==GameState.turn && widget.player.steps==0){
      int x=Random().nextInt(5)+1;
      print("Step Increased "+x.toString());
      if(widget.player.playerNo==1){
        stepKey1.currentState?.increaseSteps(x);
      }else{
        stepKey2.currentState?.increaseSteps(x);
      }
    }
  }

  void decreaseSteps(){
    if(widget.player.steps<=0) return;
    if(widget.player.playerNo==1){
      stepKey1.currentState?.decreaseSteps();
    }else{
      stepKey2.currentState?.decreaseSteps();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: EdgeInsets.zero,
      crossAxisCount: 3,
     // mainAxisSpacing: 10,
     // crossAxisSpacing: 10,

      children: [

        GestureDetector(
          onTap: () {},
          child: Container(color: Colors.black,),
        ),
        GestureDetector(
          onTap: () {  //UP
            print(widget.player.playerNo.toString() + " "+ " U P ");
            up();
          },

         child: Container(
           child: FittedBox(
            fit: BoxFit.fitWidth, child: Icon(Icons.arrow_drop_up_outlined,),) ,),),
        GestureDetector(
          onTap: () {},
          child: Container(color: Colors.black,),
        ),
        GestureDetector(
          onTap: () {
            left();
          },
          child: Container(child:FittedBox(
    fit: BoxFit.fitWidth, child: Icon(Icons.arrow_left_outlined)),
        ),),
        GestureDetector(
          onTap: () {
            increaseSteps();
          },
          child: Container(child:FittedBox(
    fit: BoxFit.fitWidth, child: Icon(Icons.add_circle_outline_outlined)),
        ),),
        GestureDetector(
          onTap: () {
            right();
          },
          child: Container(child:FittedBox(
    fit: BoxFit.fitWidth, child: Icon(Icons.arrow_right_outlined)),
        ),),
        GestureDetector(
          onTap: () {},
          child: Container(color: Colors.black,),
        ),
        GestureDetector(
          onTap: () {
            down();
          },
          child: Container(child:FittedBox(
    fit: BoxFit.fitWidth, child: Icon(Icons.arrow_drop_down_outlined)),
        ),),
        GestureDetector(
          onTap: () {},
          child: Container(color: Colors.black,),
        ),

      ],

    );
  }
}

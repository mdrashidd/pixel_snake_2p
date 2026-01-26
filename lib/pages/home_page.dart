import 'dart:math';
import '../states/stack.dart';
import 'package:flutter/material.dart' hide Stack;
import 'package:pixel_snake_2p/keys.dart';
import 'package:pixel_snake_2p/states/player.dart';
import 'package:pixel_snake_2p/widgets/buttons.dart';
import 'package:pixel_snake_2p/widgets/grid_builder.dart';
import 'package:pixel_snake_2p/widgets/power.dart';
import 'package:pixel_snake_2p/widgets/steps.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late Player p1;
  late Player p2;

  @override
  void initState() {
    p1 = Player(playerNo: 1, steps: 0, powers: 1, point: 11, stack: Stack<int>());
    p2 = Player(playerNo: 2, steps: 0, powers: 1, point: 132, stack: Stack<int>());
    p1.stack.push(11);
    p2.stack.push(132);
    super.initState();
  }

  @override
  void dispose(){
    p1.stack.clear();
    p2.stack.clear();
    super.dispose();
  }



  Color? backgroundColor= GameState.turn==2? Colors.blue[200] : Colors.red[200];
  void changeBackGroundColor(){
    setState(() {
      backgroundColor = backgroundColor==Colors.red[200] ? Colors.blue[200] : Colors.red[200];
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final sqSide = width;
    final smallSqSide = (height - sqSide) / 2;
    final remSide = (sqSide - smallSqSide / 2) / 2;
    return Container(
      color: backgroundColor ?? Colors.black,
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constrains) {
              return SizedBox(height: smallSqSide / 2);
            },
          ),
          LayoutBuilder(
            builder: (context, constrains) {
              return Container(
                //color: Colors.black,
                height: smallSqSide / 2,
                child: Row(
                  children: [
                    Expanded(
                      child: Transform.rotate(
                        angle: pi,
                        child: Steps(player: p1, key: stepKey1),
                      ),
                    ),
                    //SizedBox(width: width*0.05,),
                    LayoutBuilder(
                      builder: (context, constrains) {
                        return Container(
                          width: smallSqSide / 2,
                         // color: Colors.blueGrey,
                          child: Buttons(player: p1,),
                        );
                      },
                    ),
                    // SizedBox(width: width*0.3,),
                    Expanded(
                      child: Transform.rotate(
                        angle: pi,
                        child: Power(player: p1, key:powerKey1),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          //Expanded(child: SizedBox(height: height,)),
          LayoutBuilder(
            builder: (context, constrains) {
              return Container(
                
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/images/grass.png'), fit: BoxFit.contain,),
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(0),
                  border: Border.all(
                    color: Colors.black,
                    width: 3,
                  ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha:0.2),
                    blurRadius: 8,
                    spreadRadius: 2,
                    offset: Offset(2, 4),
                  ),
                ],
              ),
                height: sqSide,
                child:
                GridBuilder(player1: p1, player2: p2 ,key: gridBuilderKey, changeBackGroundColor:changeBackGroundColor,),
              );
            },
          ),
          //SizedBox(height: 20,),
          LayoutBuilder(
            builder: (context, constrains) {
              return Container(
                //color: Colors.black,
                height: smallSqSide / 2,
                child: Row(
                  children: [
                    Expanded( child: Power(player: p2, key: powerKey2,)),
                    //SizedBox(width: 25,),
                    LayoutBuilder(
                      builder: (context, constrains) {
                        return Container(
                          width: smallSqSide / 2,
                         // color: Colors.brown,
                          child: Buttons(player: p2,),
                        );
                      },
                    ),
                    // SizedBox(width: 25,),
                    Expanded(child: Steps(player: p2, key: stepKey2)),
                  ],
                ),
              );
            },
          ),
          LayoutBuilder(
            builder: (context, constrains) {
              return SizedBox(height: smallSqSide / 2);
            },
          ),
        ],
      ),
    );
  }
}

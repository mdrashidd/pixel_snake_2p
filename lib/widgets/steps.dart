import 'package:flutter/material.dart';

import '../states/player.dart';

class Steps extends StatefulWidget {
  final Player player;
  const Steps({required this.player ,super.key});


  @override
  State<Steps> createState() => StepsState();
}

class StepsState extends State<Steps> {
  void increaseSteps(int x){
    setState(() {
      widget.player.steps+=x;
    });
  }

  void decreaseSteps(){
    setState(() {
      widget.player.steps-=1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(width: 130,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(widget.player.steps.toString(), style: TextStyle(fontSize: 70, decoration: TextDecoration.none, color: widget.player.playerNo==2 ? Colors.blue[700] : Colors.red[800]),),
    );
  }
}

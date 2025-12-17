import 'package:flutter/material.dart';

import '../states/player.dart';

class Power extends StatefulWidget {
  final Player player;
  const Power({required this.player,super.key});

  @override
  State<Power> createState() => PowerState();
}

class PowerState extends State<Power> {
  void increasePower(){
    setState(() {
      widget.player.powers+=1;
    });
  }

  void decreasePower(){
    setState(() {
      widget.player.powers-=1;
    });
  }

  @override
  Widget build(BuildContext context) {
    String totalPower="⚡"*widget.player.powers;
    return Container(
      width: 130,
      padding: EdgeInsets.fromLTRB(5, 20, 5, 20),
      alignment: Alignment.topCenter,
      child: Text(totalPower, style: TextStyle(decoration: TextDecoration.none,fontSize: 20, color: Colors.black),),
    );
  }
}

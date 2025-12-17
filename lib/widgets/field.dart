import 'package:flutter/material.dart';

class Field extends StatefulWidget {
  const Field({super.key});

  @override
  State<Field> createState() => _FieldState();
}

class _FieldState extends State<Field> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final sqSide = width*0.9;
    return GridView.count(
        padding: EdgeInsets.zero,
        crossAxisCount: 3,
        children: [
          Container(
            width: sqSide*0.35,
            height: sqSide*0.35,

          ),

          Container(
            width: sqSide*0.30,
            height: sqSide*0.35,
          ),

          ClipPath(
            child: Container(
              width: sqSide*0.35,
              height: sqSide*0.35,
              color: Colors.red[100],
            ),
            clipper: LeftClip(),
          ),

          Container(
            width: sqSide*0.35,
            height: sqSide*0.30,
          ),

          Container(
            width: sqSide*0.30,
            height: sqSide*0.30,
          ),

          Container(
            width: sqSide*0.35,
            height: sqSide*0.30,
          ),

          ClipPath(
            clipper: RightClip(),
            child: Container(
              width: sqSide*0.35,
              height: sqSide*0.35,
              color: Colors.blue[100],

            ),
          ),

          Container(
            width: sqSide*0.30,
            height: sqSide*0.35,
          ),

          Container(
            width: sqSide*0.35,
            height: sqSide*0.35,
          ),
        ],
    );
  }
}

class LeftClip extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    Path path= Path();
    path.lineTo(0, 0);
    path.quadraticBezierTo(0, size.height, size.width, size.height);
    path.lineTo(size.width, size.height*0.95);
    path.quadraticBezierTo(size.width*0.05, size.height*0.95, size.width*0.05, 0);
    path.lineTo(0, 0);
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }

}

class RightClip extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    Path path= Path();
    path.lineTo(0, 0);
    path.quadraticBezierTo(size.width,0, size.width, size.height);
    path.lineTo(size.width*0.95, size.height);
    path.quadraticBezierTo(size.width*0.95, size.height*0.05, 0, size.height*0.05);
    path.lineTo(0, 0);
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }

}

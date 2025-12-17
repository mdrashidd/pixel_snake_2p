import '../states/stack.dart';
class Player {
  final int playerNo;
  int steps;
  int powers;
  int point;
  Stack<int> stack;
  Player({
   required this.playerNo,
   required this.steps,
   required this.powers,
    required this.point,
    required this.stack,
});
}


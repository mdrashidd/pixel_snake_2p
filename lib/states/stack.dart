class Stack<int> {
  final List<int> _list = [];

  void push(int value) => _list.add(value);

  int pop() {
    if (_list.isEmpty) {
      throw Exception("Stack is empty");
    }
    return _list.removeLast();
  }

  int peek() {
    if (_list.isEmpty) {
      throw Exception("Stack is empty");
    }
    return _list.last;
  }

  String getValues(){
    String s="[ ";
    for(int v in _list){
      s+="$v ";
    }
    return "$s ]";
  }


  bool get isEmpty => _list.isEmpty;
  get length => _list.length.toInt();

  void clear() {
    while(!isEmpty){
      _list.removeLast();
    }
  }
}

import 'couple.dart';

class Node {
  Couple? value;
  String? title;
  List<Node> children = [];
  bool isEndOfWord = false;

  Node(this.value);

  Node.T(this.title);


  void addChild(Node child) {
    if (!children.any((element) => element.value == child.value))
      children.add(child);
  }

  Node? getChild(Couple target) {
    for (var child in children) {
      if (child.value == target) return child;
    }
    return null;
  }

  @override
  String toString() {
    return 'Node $value,{$children}\n';
  }
}

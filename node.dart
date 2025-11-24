import 'couple.dart';

class Node {
  String value;
  Couple? reine;
  List<Node> children = [];
  bool isEndOfWord = false;

  Node(this.value);

  void addChild(Node child) {
    if (!children.any((element) => element.value == child.value))
      children.add(child);
  }

  Node? getChild(String target) {
    for (var child in children) {
      if (child.value == target) return child;
    }
    return null;
  }
}

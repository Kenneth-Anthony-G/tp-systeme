class Node {
  String value;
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

void afficher(Node node, [int niveau = 0]) {
  print('${'  ' * niveau}- ${node.value}');

  for (var enfant in node.children) {
    afficher(enfant, niveau + 1);
  }
}

bool searchWord(Node node, String target) {
  Node current = node;
  for (var letter in target.split('')) {
    Node? child = current.getChild(letter);
    if (child == null) return false;
    current = child;
  }
  return current.isEndOfWord;
}

void ajouterMot(Node node, String value, [int niveau = 0]) {
  Node current = node;
  if (niveau >= value.length) {
    current.isEndOfWord = true;
    return;
  }
  Node? child = current.getChild(value[niveau]);
  if (child == null) {
    child = Node(value[niveau]);
    current.children.add(child);
  }
  current = child;
  ajouterMot(current, value, niveau + 1);
}

void retirerMot(Node node, String value) {
  Node current = node;
  for (var letter in value.split('')) {
    Node? child = current.getChild(letter);
    if (child == null) {
      child = Node(letter);
      current.addChild(child);
    }
    current = child;
  }
  current.isEndOfWord = false;
}

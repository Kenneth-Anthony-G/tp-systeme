class Node {
  String value;
  List<Node> children = [];
  bool isEndOfWord = false;

  Node(this.value);

  void addChild(Node child) {
    if(!children.any((element) => element.value == child.value,)) children.add(child);
  }

  Node? getChild(String target) {
    for (var child in children) {
      if(child.value == target) return child;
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
  for (var letter in target.split('')){
    Node? child = current.getChild(letter);
    if(child == null) return false;
    current = child;
  }
  return current.isEndOfWord;
}



void ajouterMot(Node node,String value) {
  Node current = node;
  for (int i = 0; i < value.length; i++) {
    var letter = value[i];
    var child = current.getChild(letter);

    if (child == null) {
      child = Node(letter);
      current.addChild(child);
    }
    current = child;
  }
  current.isEndOfWord = true;
}

void retirerMot(Node node,String value) {
  Node current = node;
  for (int i = 0; i < value.length; i++) {
    var letter = value[i];
    var child = current.getChild(letter);

    if (child == null) {
      child = Node(letter);
    }
    current = child;
  }
  current.isEndOfWord = false;
}

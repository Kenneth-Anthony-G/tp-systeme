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
  }
}


void afficher(Node node, [int niveau = 0]) {
  print('${'  ' * niveau}- ${node.value}');

  for (var enfant in node.children) {
    afficher(enfant, niveau + 1);
  }
}

bool search(Node node, String target) {
  if(node.value == target) return true;
  for (var enfant in node.children){
   if(search(enfant, target)) return true;
  }
  return false;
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
  for (var letter in value.split('')){
    Node? child = current.getChild(letter);
    if(child == null) {
      child = Node(letter);
      current.addChild(child);
    }
    current = child;
  }
  current.isEndOfWord = true;
}

void retirerMot(Node node,String value) {
  Node current = node;
  for (var letter in value.split('')){
    Node? child = current.getChild(letter);
    if(child == null) {
      child = Node(letter);
      current.addChild(child);
    }
    current = child;
  }
  current.isEndOfWord = true;
}

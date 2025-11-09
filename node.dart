class Node {
  String? char;
  int freq;
  Node? left;
  Node? right;

  Node(this.char,this.freq,[this.left,this.right]);
}


void afficher(Node node, [int niveau = 0]) {
  print('${'  ' * niveau}- ${node.char}');
  if(!(node.left == null)) afficher(node.left!, niveau + 1);
  if(!(node.right == null)) afficher(node.right!, niveau + 1);
}


Node buildHuffman(Map<String, int> frequencies){
  List<Node> nodes = frequencies.entries.map((e) => Node(e.key, e.value),).toList();
  
  while(nodes.length > 1) {
    nodes.sort((a, b) => a.freq.compareTo(b.freq),);
    Node left = nodes.removeAt(0);
    Node right = nodes.removeAt(0);
    
    Node parent = Node(null, left.freq + right.freq,left,right);

    nodes.add(parent);
  }
  return nodes.first;
}

void generateCode(Node node,Map<String,String> codes,String code) {
    if (node.char != null){
      codes[node.char!] = code;
      return;
    }

    if(node.left != null) generateCode(node.left!, codes, code + '0' );
    if(node.right != null) generateCode(node.right!, codes, code + '1' );
}


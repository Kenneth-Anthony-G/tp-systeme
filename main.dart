import 'couple.dart';
import 'node.dart';

void main() {
  // n is the queen number
  int n = 8;

  Node root = Node.T('Racine');
  findQueenSolution([], root, n);
  print(root);

  allSolution(root);

}

void findQueenSolution(List<Couple> blackList, Node root, int n, [int level = 0]) {
  if (level == n ) {
    root.isEnd = true;
    return;
  }
  for (int i = 0; i < n; i++) {
    Couple reine = Couple(level, i);
    if(blackList.contains(reine)) continue;
    var child = root.getChild(reine);

    if (child == null){
        child = Node(reine);
        root.addChild(child);
    }
    List<Couple> nextBlacklist = List.from(blackList)
      ..addAll(giveBlackList(reine, n));

    findQueenSolution(nextBlacklist, child, n, level + 1);
  }
}


void allSolution(Node root) {
  List<List<Couple>> sol= [];
  void dfs(Node node,List<Couple> path) {
    if(node.value != null){
      path = [...path, node.value!];
    }
    if(node.isEnd == true) {
      sol.add(path);
      return;
    }
    for (var child in node.children) {
      dfs(child, path);
    }
  }

  dfs(root, []);

  for (int i = 0; i < sol.length; i++) {
  print('Solution ${i + 1}\n');
  print(sol[i]);
  print('\n');
  }
}
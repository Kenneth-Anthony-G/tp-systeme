import 'couple.dart';
import 'node.dart';

void main() {
  int n = 8;
  Couple reine = Couple(2, 1);

  Set<Couple> sol = giveBlackList(reine, n);

  print('nombre de solution : ${sol.length}');

  for (Couple c in sol) {
    print('$c\n');
  }

  Node racine = Node.T('Racine');
  findQueenSolution([], racine, n);
  print(racine);

}

void findQueenSolution(List<Couple> blackList, Node tree, int n, [int niveau = 0]) {
  if (niveau == n ) {
    return;
  }
  for (int i = 0; i < n; i++) {
    Couple reine = Couple(niveau, i);
    if(blackList.contains(reine)) continue;
    var child = tree.getChild(reine);

    if (child == null){
        child = Node(reine);
        tree.addChild(child);
    }
    List<Couple> nextBlacklist = List.from(blackList)
      ..addAll(giveBlackList(reine, n));

    findQueenSolution(nextBlacklist, child, n, niveau + 1);
  }
}

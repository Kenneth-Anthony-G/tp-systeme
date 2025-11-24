import 'couple.dart';
import 'node.dart';


void main() {
 int n = 4;
  Couple reine = Couple(2, 1);

  Set<Couple> sol = giveBlackList(reine, n);

  print('nombre de solution : ${sol.length}');

  for (Couple c in sol) {
    print('$c\n');

  }

}

void givePosition(List<Couple> blackList,Node tree,int n,[int niveau = 0]){
 Node current = tree;
 List<Couple> blackListCop = blackList;
 if(niveau == n){
  return;
 }
 for (int i = 0; i < n; i++) {
  Couple reine = Couple(n, i);
  if(!blackList.contains(reine)){
   Node child = Node(reine);
   current.addChild(child);
   blackListCop += giveBlackList(reine, n).toList();
   current = child;
  }
 }

}
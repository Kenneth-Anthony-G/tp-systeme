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
  for ()


}

void givePosition(List<Couple> blackList,Node tree,int n,[int niveau = 0]){
 if(niveau == n){
  return;
 }
 for (int i = 0; i < n; i++) {
  if
 }

}
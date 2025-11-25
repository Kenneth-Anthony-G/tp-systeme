class Couple {
  int i;
  int j;
  Couple(this.i, this.j);

  @override
  String toString() {
    return '($i, $j)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || other is Couple && other.i == i && other.j == j ;
  }

  @override
  int get hashCode {
    return Object.hash(i, j);
  }
}
// Function who return all position the queen can take
Set<Couple> giveBlackList(Couple queen,int n) {
  List<Couple> vertical =[];
  List<Couple> horizontal =[];
  List<Couple> diagonal =[];

  int i = queen.i;
  int j = queen.j;

  for (int k = 0; k < n; k++) {
    horizontal.add(Couple(k, j));
    vertical.add(Couple(i, k));
  }

  for (int k = 1; i + k < n && j + k < n; k++) {
    Couple c = Couple(i + k, j + k);
    diagonal.add(c);
  }
  for (int k = 1; i - k >= 0 && j - k >= 0; k++) {
    Couple c = Couple(i - k, j - k);
    diagonal.add(c);
  }
  for (int k = 1; i - k >= 0 && j + k < n; k++) {
    Couple c = Couple(i - k, j + k);
    diagonal.add(c);
  }
  for (int k = 1; i + k < n && j - k >= 0; k++) {
    Couple c = Couple(i + k, j - k);
    diagonal.add(c);
  }

  Set<Couple> result =  {...vertical, ...horizontal, ...diagonal};
  result.remove(Couple(i, j));

  return result;

}
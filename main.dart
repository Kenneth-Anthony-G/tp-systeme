import 'node.dart';


void main() {

  Node noeud1 = Node('Racine');
  Node noeud2 = Node('Feuille');

  print(noeud1.value); // affiche : Racine
  print(noeud2.value); // affiche : Feuille

  Node racine = Node('Racine');

  ajouterMot(racine, 'manger',0);
  ajouterMot(racine, 'dormir',0);
  ajouterMot(racine, 'boire',0);
  ajouterMot(racine, 'boirereru',0);

  afficher(racine);


}

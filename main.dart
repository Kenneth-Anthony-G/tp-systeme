import 'node.dart';


void main() {

  Node noeud1 = Node('Racine');
  Node noeud2 = Node('Feuille');

  print(noeud1.value); // affiche : Racine
  print(noeud2.value); // affiche : Feuille

  Node racine = Node('Racine');

  ajouterMot(racine, 'manger');
  ajouterMot(racine, 'dormir');
  ajouterMot(racine, 'boire');
  ajouterMot(racine, 'boirereru');

  afficher(racine);

  print(searchWord(racine, 'mang'));
  print(searchWord(racine, 'manger'));
  print(searchWord(racine, 'boire'));
  print(searchWord(racine, 'boirer'));
  print(searchWord(racine, 'dormir'));
  print(searchWord(racine, 'boirereru'));

  retirerMot(racine, 'boirereru');

  print(searchWord(racine, 'boirereru'));

  print(searchWord(racine, 'boirereru'));
  ajouterMot(racine, 'boirereru');

  print(searchWord(racine, 'boirereru'));



}


import 'node.dart';

void main() {
  String word = "Bonjour tout le monde je suis aller manger avec mes amis on a but de la bierre. Maintenant tout le mode rentrer chez lui c'est comme ça";
  Map<String, int> freq = countLetter(word);

  Node racine = buildHuffman(freq);

  afficher(racine);

  Map<String, String> codes = {};
  generateCode(racine, codes, '');

  Map<String, String> decodes = {
    for (var entry in codes.entries) entry.value : entry.key
  };

  print(codes);
  print(decodes);
  String wordCode = codeHuffMan(codes, word);
  String wordDecode = decodeHuffman(decodes, wordCode);

  print(wordCode);
  print(wordDecode);
}

String codeHuffMan(Map<String, String> codes, String word) {
  String solution = '';
  for (var letter in word.split('')) {
    solution += codes[letter]!;
  }
  return solution;
}

String decodeHuffman(Map<String, String> decodes, String word) {
  String solution = '';
  int i = 0;
  String current = '';
  while (i < word.length) {
    current += word[i];
    if (decodes.containsKey(current)) {
      solution+= decodes[current]!;
      current = '';
    }
    i++;
  }

  return solution;
}

Map<String, int> countLetter(String sentence) {
  Map<String, int> sol = {};
  for (String letter in sentence.split('')) {
    sol[letter] = sol[letter] ?? 0 + 1;
  }

  return sol;
}

public static List<String> dealIntoPiles(List<String> cards, Integer pileCount) {
  // Write your code here to deal the cards round robin into piles
 


if (pileCount <= 0) {
    return new List<String>();
  }

  List<List<String>> piles = new List<List<String>>();
  for (Integer i = 0; i < pileCount; i++) {
    piles.add(new List<String>());
  }

  for (Integer i = 0; i < cards.size(); i++) {
    Integer pileIndex = Math.mod(i, pileCount);
    piles[pileIndex].add(cards[i]); 
  }

  List<String> result = new List<String>();
  for (List<String> pile : piles) {
    result.add(String.join(pile, ','));
  }

  return result;  





   
}


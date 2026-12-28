public static List<String> dealIntoPiles(List<String> cards, Integer pileCount) {
  // Write your code here to deal the cards round robin into piles
  
  /** 
  input ['A', 'B', 'C', 'D', 'E'], pileCount = 2
  Output: ['A,C,E', 'B,D']
  Math.mod(dividend, divisor)
  Math.mod(0, 2) = 0
  Math.mod(1, 2) = 1
  Math.mod(2, 2) = 0
  Math.mod(3, 2) = 1
  Math.mod(4, 2) = 0
  
  Input: cards = ['A', 'B', 'C'], pileCount = 3
  Output: ['A', 'B', 'C']
  Math.mod(0, 3) = 0 === the index of List<String> === innerCards
  Math.mod(1, 3) = 1
  Math.mod(2, 3) = 2 
  loop through  input  
    Build a List<List<String>> with one inner list per pile before you start dealing
Math.mod(i, pileCount) turns the card index into the pile that card belongs to
String.join(pile, ',') collapses each pile into its comma separated String
  **/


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


public static String shortestRepeatingUnit(String text) {
	// Write your code here to find the shortest repeating unit
	if(text == null || String.isBlank(text) || text == ''){ return text; }
	String shortString = '';
  for (Integer i = 1; i <= text.length(); i++) {
		Integer dividend = text.length(); 
		Integer divisor = i;
 		if(Math.mod(dividend,divisor) == 0){ 
			//String result = baseStr.repeat(count); 
			if(i==1) { 
				shortString = text.left(1);
				if(shortString.repeat(dividend).toLowerCase() == text.toLowerCase()){ 
					return shortString;
				}
			}
			shortString = text.substring(0,i);
			if(shortString.repeat(divisor).toLowerCase() == text.toLowerCase()){ 
				return shortString;
			}
		}
	
	}

	return shortString;
}
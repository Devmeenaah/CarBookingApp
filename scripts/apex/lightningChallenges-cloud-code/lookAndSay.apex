public static String lookAndSay(String digits) {
	// Write your code here to build the next look-and-say term
	System.debug('Reading digits: ' + digits);
	//loop through string 
	//if n != n+1 && n is integer 
	  //spell out substring 
		//to spell out substring
			// get lenght of substring and the common integer 
			// concatenate result 
	// else if n == n + 1 
	    // create concatenate substring 
	//handle last index to avoid out of index range 

	if(digits == '' ) { return ''; }
	if(digits == null) { return null; }
	
	String spellSequence = ''; 
	if(digits.trim().isNumeric()){ 
		Integer sequenceCount = 1; 

		for (Integer i = 0; i < digits.length(); i++) {
			String currentDigit = digits.substring(i, i + 1);
			String nextDigit = i != digits.length() - 1 ? digits.substring(i+1, i + 2) : ''; 

			if(currentDigit == nextDigit) { 
				sequenceCount++;  
			} 
			
			else if(currentDigit != nextDigit) { 
				spellSequence+= String.valueOf(sequenceCount) + String.valueOf(currentDigit);
				sequenceCount = 1; 
			} 
 		}
 	}

	return spellSequence;
}
public static String removeNthOccurrence(String text, String target, Integer n) {
	// Write your code here to remove only the Nth occurrence of target
	System.debug('Removing occurrence ' + n + ' of ' + target);
  // Removes only the Nth occurrence of the target substring from the given text
	System.debug('Removing occurrence ' + n + ' of ' + target);
	if(text == null || String.isBlank(target) || n < 1){ 
		return null;
	}
	//handle when target.lenght()*occurence > text.lenght()
	if((target.length()*n) > text.length() || !text.contains(target)){ 
		return text;
	}

	String result = ''; 
	Integer fromIndex = 0;
	
	Integer occurrenceIndex = -1;
	Integer searchFrom = 0;
	for (Integer i = 1; i <= n; i++) {
		occurrenceIndex = text.indexOf(target, searchFrom);
		if (occurrenceIndex == -1) {
			// Nth occurrence does not exist, return original text
			return text;
		}
		searchFrom = occurrenceIndex + target.length();
	}
	// Remove the Nth occurrence
	result = text.substring(0, occurrenceIndex) + text.substring(occurrenceIndex + target.length());

	return result;
}
public static String squeezeRepeats(String text) {
	//handle empty string
	if(String.isBlank(text)) { return ''; }  
	
	//concatenate characters, start with an empty string
	String result = ''; 

	//append first char and ignore first character when p
	result+=text.substring(0,1);

	for (Integer i = 0; i < text.length(); i++) {
		if(i != 0){ 
			if(text.charAt(i) != text.charAt(i - 1)){ 
				result+=text.substring(i,i+1); 
			}
		}
	}

	return result;
}
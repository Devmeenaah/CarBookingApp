 
public static String shiftLettersByIndex(String text) {
  if(text == null || text == ''){ return text;}
  
  List<Integer> shiftedCodes = new List<Integer>();
    for(Integer i = 0; i < text.length(); i++){
        Integer charCode = text.charAt(i); 
		if((charCode >= 65 && charCode <= 90) || (charCode >= 97 && charCode <= 122)) {
			Integer base = (charCode >= 65 && charCode <= 90) ? 65 : 97;
			Integer shiftedCode = base + Math.mod((charCode - base + i), 26);
			shiftedCodes.add(shiftedCode);
		} else {
			shiftedCodes.add(charCode);
		}
    }
    return String.fromCharArray(shiftedCodes);

}


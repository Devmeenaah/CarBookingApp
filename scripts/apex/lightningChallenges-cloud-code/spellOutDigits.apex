// Use .apex files to store anonymous Apex.
// You can execute anonymous Apex in VS Code by selecting the
//     apex text and running the command:
//     SFDX: Execute Anonymous Apex with Currently Selected Text
// You can also execute the entire file by running the command:
//     SFDX: Execute Anonymous Apex with Editor Contents
 public static String spellOutDigits(String digits) {
	//handle null value 
	if(String.isBlank(digits) || digits == null) {return '';}

	else { 
		//create a lookup map containing digits and its spelling
		Map<Integer, String> numberWords = new Map<Integer, String>{0 => 'Zero', 1 => 'One', 2 => 'Two',3 => 'Three', 4 => 'Four', 5 => 'Five', 6 => 'Six', 7 => 'Seven', 8 => 'Eight', 9 => 'Nine' };
		String spellOutDigits = '';
		
		for(Integer i=0; i<digits.length(); i++){ 
			//use isNumeric() to ignore non digits 
			String digitSpelling; 

			if(i!=0 && digits.substring(i,i+1).isNumeric() ){ 
					digitSpelling =  numberWords.get(Integer.valueOf(digits.substring(i,i+1)));
					spellOutDigits += digitSpelling + ' ';
			}else if(i==0 && digits.substring(0,1).isNumeric() ){
					digitSpelling =  numberWords.get(Integer.valueOf(digits.substring(0,1)));
					spellOutDigits += digitSpelling + ' ';
			}

		}
		return spellOutDigits.toLowerCase().trim();
	}
	
 }
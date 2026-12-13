public static Map<String, List<String>> invertByValue(Map<String, String> source) {
	// Write your code here to group the source keys under their shared values
	System.debug('Inverting the map by value');
	
	Map<String, List<String>> result = new Map<String, List<String>>(); 

	//check null and return empty map 
	if(source == null || source.isEmpty()) {return result;}
	
	//loop through 
	for(String aKey : source.keySet()){ 
		if(aKey != null){ 
			//get value of the key - value 
			String aValue = source.get(aKey); 
			
			//skip entry when value is not null
			if(aValue != null) { 
				//check if value is not a key in result 
				if(!result.containsKey(aValue)){ 
					//add a new entry to the result === with key as aValue and empty list as value, add aKey as first value 
					List<String> valuelist =  new List<String>();
					valuelist.add(aKey);
					valuelist.sort(); 
					result.put(aValue,valuelist);
				}else {  //else, result does not contain aValue as key 
				 //get existing list from result, add aKey as a new entry to value list  
				 List<String> valueList = result.get(aValue); 
				 valueList.add(aKey);
				 valueList.sort(); 
				 result.put(aKey,valueList);
				}
			}
		}
	}

	return result;
}
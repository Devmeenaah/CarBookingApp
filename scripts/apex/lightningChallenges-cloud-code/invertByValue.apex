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
				 result.put(aValue,valueList);
				}
			}
		}
	}

	return result;
}


//make code better, optimize for performance and readability  
public static List<String> flattenNestedMap(Map<String, Map<String, Integer>> nested) {
	// Write your code here to flatten the nested map
	if(nested == null || nested.isEmpty()) {
		return new List<String>();
	}

	List<String> result = new List<String>();
	for(String outerKey : nested.keySet()) {
		if(String.isBlank(outerKey)) {
			continue;
		}

		Map<String, Integer> innerMap = nested.get(outerKey);
		if(innerMap == null || innerMap.isEmpty()) {
			continue;
		}

		List<String> innerKeys = new List<String>(innerMap.keySet());
		innerKeys.sort();

		List<String> flattenedEntries = new List<String>();
		for(String innerKey : innerKeys) {
			if(!String.isBlank(innerKey)) {
				Integer innerValue = innerMap.get(innerKey);
				flattenedEntries.add(outerKey + '.' + innerKey + '=' + String.valueOf(innerValue));
			}
		}

		if(!flattenedEntries.isEmpty()) {
			result.add(String.join(flattenedEntries, ', '));
		}
	}
	result.sort();

	return result;
} 
	 
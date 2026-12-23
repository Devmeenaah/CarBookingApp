public with sharing class flattenNestedMap {
    public static List<String> flattenNestedMap1(Map<String, Map<String, Integer>> nested) {
	// Write your code here to flatten the nested map
 	if(nested == null || nested.isEmpty() || nested.size() < 0 ) { return new List<String>(); }
	
	List<String> result = new List<String>(); 
	for(String outterKey : nested.keySet()){ 
		String flattenOutterEntry = ''; 
		if(!String.isBlank(outterKey)){ 
			if( nested.get(outterKey) != null ) {  
				Map<String, Integer> innerMap = nested.get(outterKey); 

				//lopp through inner map 
				if(innerMap != null){  
					for(String innerKey : innerMap.keySet()){  
						Integer innerValue = innerMap.get(innerKey); 
					
						flattenOutterEntry = flattenOutterEntry == '' ? outterKey+'.'+innerKey+'='+String.valueOf(innerValue)
																													: flattenOutterEntry + ', ' 
																														+ outterKey+'.'+innerKey+'='+String.valueOf(innerValue);
				}
					result.add(flattenOutterEntry); 
				}
			} 

		}
	}
	result.sort(); 


	return result.size() > 0 ? result : new List<String>();
   }

   public static List<String> flattenNestedMapReview(Map<String, Map<String, Integer>> nested) {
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

}
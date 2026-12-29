public static Boolean isPronic(Integer candidate) {
	if(candidate == null || candidate < 0){ return false; }

	for(Integer i = 0; i <= Math.sqrt(candidate); i++){ 
		Integer k = i + 1; 
		if( (k * i) == candidate && i == ( k - 1)){ 
			return true; 
		}
	}
	return false;
}
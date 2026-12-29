public static Integer largestDateGap(List<Date> dates) { 
	if(dates == null || dates.isEmpty() || dates.size() <= 1){ 
		return 0;
	}
	dates.sort(); 
	Integer maxDaysBetween = 0; 
	for(Integer i = 0; i < dates.size(); i++) { 
		Integer currentGap = i != (dates.size() - 1)
													? dates[i].daysBetween(dates[i+1]) 
													: 0; 
		maxDaysBetween = maxDaysBetween > currentGap
												? maxDaysBetween 
												: currentGap;
	}
	return maxDaysBetween;
}

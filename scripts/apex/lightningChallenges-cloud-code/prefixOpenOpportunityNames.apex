public static Integer prefixOpenOpportunityNames() {
	List<Opportunity> openOpps = [SELECT Name, Id FROM Opportunity WHERE IsClosed = false]; 
    Integer updatedCount = 0; 

	for(Opportunity opp : openOpps){ 
		if(!opp.Name.startsWith('FY26 - ')) { 
			opp.Name = 'FY26 - '+opp.Name;
			updatedCount++;
		}
 	}

	if(updatedCount > 0) { 
		update openOpps; 
	}
 
	return updatedCount;
}
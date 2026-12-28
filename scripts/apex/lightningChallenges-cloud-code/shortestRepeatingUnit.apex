public static Integer cloneWonOpportunities() {
	// This method supports bulk processing by operating on lists and using set-based logic for efficiency.
	// Operational efficiency is addressed by minimizing SOQL queries and DML statements (one insert for all new records).
	// Error handling is not explicitly implemented; consider adding try-catch blocks and logging for production use.
	try{ 
		List<Opportunity> closedOpps = [SELECT  Id, Name, StageName, CloseDate FROM Opportunity WHERE StageName = 'Closed Won']; 
		List<Opportunity> renewedOpps = [SELECT Id, Name FROM Opportunity WHERE Name LIKE '%Renewal%'];
		Set<String> distinctRenewedOppsName = new Set<String>();
	
		//if name contain 'Renewal', then renewal exist 
		if(!renewedOpps.isEmpty()) { 
			for(Opportunity renewed : renewedOpps){ 
				distinctRenewedOppsName.add(renewed.Name);
			}
		} 
	
		List<Opportunity> createRenewalOpps = new List<Opportunity>();

		//create new renewed opps for closed opps that do not have a renewal obj. 
		//loop through closed won opps, if set does not contain opps name + renewal
			//create opps, add to insert list 
		for(Opportunity closedOpp : closedOpps){ 
			String renewalName = closedOpp.Name+' - Renewal'; 

			if(!distinctRenewedOppsName.contains(renewalName)){ 
				//clone closed won opportunity 
				Opportunity newOpp = closedOpp.clone(false, true, false, false);
				newOpp.Name = closedOpp.Name +' - Renewal';
				newOpp.CloseDate = closedOpp.CloseDate.addYears(1);
				newOpp.StageName = 'Prospecting';

				//add to insert list 
				createRenewalOpps.add(newOpp);
			}

		}

		if(!createRenewalOpps.isEmpty()){ 
			insert createRenewalOpps; 
		}
	}catch(Exception e){ 
		System.debug('Error: ' + e.getMessage());
	}catch(DmlException d){ 
		System.debug('DML Error: ' + d.getMessage());
	}
	return createRenewalOpps.size();
}


/**
Using SOQL aggregation, return the number of Accounts that are associated with more than one Opportunity. Group Opportunity records by their parent Account and count the Accounts that have more than one related Opportunity.

Examples:

Scenario: Three Accounts exist in the org.
- Account A has 3 related Opportunities -> counted (more than one)
- Account B has 1 related Opportunity   -> excluded (not more than one)
- Account C has 2 related Opportunities -> counted (more than one)
use count and soql in solution */
public static Integer countAccountsWithMultipleOpportunities() {
	// This method uses SOQL aggregation to count the number of Accounts with more than one related Opportunity.
	// It groups Opportunities by their parent Account and counts the Accounts that have more than one related Opportunity.
	Integer accountCount = 0;
	try {
		List<AggregateResult> results = [SELECT AccountId, COUNT(Id) opportunityCount 
										 FROM Opportunity 
										 GROUP BY AccountId 
										 HAVING COUNT(Id) > 1];
		accountCount = results.size();
	} catch (Exception e) {
		System.debug('Error: ' + e.getMessage());
	}
	return accountCount;
}


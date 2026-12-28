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


public static Decimal openAmountSpread() {
	// Write your code here to return the gap between the largest and smallest open Amount
	List<AggregateResult> ar = [SELECT MAX(Amount) maxAmount, MIN(Amount) minAmount 
															FROM  Opportunity WHERE Amount != null AND IsClosed = false];

 	if( ar != null && ar.size() > 0){ 
		Decimal maxAmount =  (Decimal)ar[0].get('maxAmount'); 
		Decimal minAmount =  (Decimal)ar[0].get('minAmount'); 

		return (maxAmount - minAmount);
	}

	return Decimal.valueOf(0);
}
public with sharing class QueueableTotalCarValue implements Queueable{
    private Set<Id> carIds;

    public QueueableTotalCarValue(Set<Id> carIds) {
        this.carIds = carIds;
    }

    public void execute(QueueableTotalCarValue context) {
        List<Car__c> carsToUpdate = new List<Car__c>();
        Map<Id, Decimal> totalRevenuebyCarId = new Map<Id, Decimal>();

        for(AggregateResult ar : [SELECT Car__c, sum(Total_Paid_Amount__c) totalRevenue FROM Booking__c WHERE Car__c IN :carIds GROUP BY Car__c]) { 
            totalRevenuebyCarId.put((Id)ar.get('Car__c'), (Decimal)ar.get('totalRevenue'));
        }

        for(Id carId : carIds) {
            Car__c car = new Car__c(Id = carId);
            car.Total_Booking__Value__c  = totalRevenuebyCarId.get(carId) != null ? totalRevenuebyCarId.get(carId) : 0;
            carsToUpdate.add(car);
        }

        //update cars in try / catch 

        try{ 
            if(!carsToUpdate.isEmpty()) {
                update carsToUpdate;
            }
        }catch (Exception ex) {
            System.debug('Error updating total booking value for cars: ' + ex.getMessage());
            Log logger = Log.get(); 
            logger.publish('Error updating total booking value for cars: ' + ex.getMessage());
        }

    } 
}

public static Integer stampStageInNextStep() {
	// Write your code here to stamp the stage onto every open opportunity
	List<Opportunity> openOpportunity = [SELECT StageName FROM   Opportunity WHERE  IsClosed = false ];

	if(openOpportunity == null || openOpportunity.size() <= 0)	{ 
		return 0;
	}					

  List<Opportunity> updatedOpps = new List<Opportunity>();
  results = Database.update(openOpportunity, false); 
	for(Database.SaveResult sr : results){ 
		System.debug('update successfull - ' +  sr.isSuccess());
 
		if(sr.isSuccess()) {  updateCount++; }
 	} 

	return updateCount;
}

//fix below code with this statement 
public static List<Integer> rankElements(List<Integer> nums) {
	if (nums == null || nums.isEmpty()) {
		return new List<Integer>();
	}

	List<Integer> distinctNums = new List<Integer>(new Set<Integer>(nums));
	distinctNums.sort();

	Map<Integer, Integer> rankByValue = new Map<Integer, Integer>();
	for (Integer i = 0; i < distinctNums.size(); i++) {
		rankByValue.put(distinctNums[i], distinctNums.size() - i);
	}

	List<Integer> ranks = new List<Integer>();
	for (Integer num : nums) {
		ranks.add(rankByValue.get(num));
	}
	return ranks;
}

//fix below code 
public static Integer roundOpenOpportunityAmounts() {
	// Write your code here to round every open Opportunity Amount up to the next 10,000
	System.debug('Rounding open opportunity amounts');

	List<Opportunity> opps = [SELECT Id, Amount FROM Opportunity WHERE IsClosed = false AND Amount != null AND Amount > 0];
  
	List<Opportunity> oppsToUpdate = new List<Opportunity>(); 

	for(Opportunity anOpp : opps){ 
		Long roundUpAmmount = ( (anOpp / 10000).round(System.RoundingMode.CEILING) ) * 10000; 
		anOpp.Amount = roundUpAmmount;
	}

	List<SaveResult> results = Database.update(opps, false); 
	Integer updateCount = 0; 

	for(Database.SaveResult sr : results){ 
			if(sr.isSuccess()){ 
				 updateCount++; 
			}
 	}

	return updateCount > 0 ? updateCount : 0; 
  } 
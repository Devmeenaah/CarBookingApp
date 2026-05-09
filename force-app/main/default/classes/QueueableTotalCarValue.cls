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
        try { 
            if(!carsToUpdate.isEmpty()) {
                update carsToUpdate;
            }
        } catch (Exception ex) {
            System.debug('Error updating total booking value for cars: ' + ex.getMessage());
            Log logger = Log.get(); 
            logger.publish('Error updating total booking value for cars: ' + ex.getMessage());
        }

    }


    
}
public with sharing class BookingTriggerHandler extends TriggerHandler {
    override public void afterUpdate(){ 
        //call booking trigger service class 
        BookingTriggerHandlerService.updateTotalBookingValueForCar(Trigger.new, (Map<Id,Booking__c>)Trigger.oldMap);
    }
}
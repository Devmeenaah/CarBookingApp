public with sharing class BookingTriggerHandlerService {
    
    public static void updateTotalBookingValueForCar(List<Booking__c> bookings, Map<Id, Booking__c> oldBookingMap) {
        //If booking status is closed, update the revenue of the booking. 
        Set<Id> carsToUpdate = new Set<Id>();

        for(Booking__c booking : bookings) {
            if(booking.Status__c == Constants.BOOKING_CLOSED_STATUS && oldBookingMap.get(booking.Id) != null && oldBookingMap.get(booking.Id).Status__c != BOOKING_CLOSED_STATUS)  {
                //Calculate the total booking revenue for the car
                Decimal totalBookingRevenue = calculateTotalBookingRevenue(booking);
                
                carsToUpdate.add(booking.Car__c.Id);
            }
        }

        if(carsToUpdate.isEmpty()) {
            return;
        }
        
        //Submit queueable to process the total booking value for the cars
        System.enqueueJob(new QueueableTotalCarValue(carsToUpdate));

    }

    public static Decimal calculateTotalBookingRevenue(Booking__c booking) {
        //Calculate the total booking revenue based on the payment records related to the booking
        Decimal totalRevenue = 0;
        for(Payment__c payment : [SELECT Amount__c FROM Payment__c WHERE Booking__c = :booking.Id]) {
            totalRevenue += payment.Amount__c;
        }
        return totalRevenue;
    }




}
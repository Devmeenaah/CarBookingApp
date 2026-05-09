
@isTest
public with sharing class BookingTriggerTest {
    public BookingTriggerTest() {
        //constructor
    }

    //data setup for the test class
    @TestSetup
    static void makeData(){
        TestDataFactory.createContacts(2); 
        TestDataFactory.createCars(2);
    }

    @isTest 
    static void testAfterBookingStatusClosed(){ 
        //Create a booking with open status
        Contact contact = [SELECT Id, Total_Bookings_Value_c from  Contact LIMIT 1];
        Car__c car = [SELECT Id FROM Car__c LIMIT 1];

        Booking__c booking = new Booking__c(
            Name = 'Test Booking',
            Contact__c = contact.Id,
            Car__c = car.Id,
            Status__c = Constants.BOOKING_OPEN_STATUS, 
            Start_date_time = datetime.now().addDays(1), 
            End__date_time_c = datetime.now().addDays(3),
            payment_status_c = Constants.BOOKING_PAYMENT_PENDING, 
            Final_Booking_Price_c = 200
        );
        insert booking; 

        //create payment - -security deposit, 20% of final booking price
        System_Thresholds_mdt threshou= System_Thresholds_mdt.getInstance(Constants.SECURITY_DEPOSIT_THRESHOLD);
        Decimal securityDepositPercent = Decimal.valueOf(threshou.Value__c/100);
        Decimal securityDepositAmount = booking.Final_Booking_Price_c * securityDepositPercent;

        
        PaymentTransaction__c payment = new PaymentTransaction__c(
            Name = 'Test Payment',
            Booking__c = booking.Id,
            Amount__c = securityDepositAmount,
            Type__c = Constants.TYPE_SECURITY_DEPOSIT,
            Status__c = Constants.SUCCESS, 
            Transaction_Date__c = datetime.now();
                                                                                                                                               
        );

         PaymentTransaction__c payment = new PaymentTransaction__c(
            Name = 'Test Payment',
            Booking__c = booking.Id,
            Amount__c = booking.Final_Booking_Price_c - securityDepositAmount,
            Type__c = Constants.TYPE_INITIAL_PAYMENT,
            Status__c = Constants.SUCCESS, 
            Transaction_Date__c = datetime.now()                                                                                                                                 
        );

         List<PaymentTransaction__c> payments = new List<PaymentTransaction__c>();

        insert payments;

        Test.startTest();
           booking.Status__c = Constants.BOOKING_CLOSED_STATUS;
           update booking;
        Test.stopTest();    

        Car__c updatedCar = [SELECT Id, Total_Booking__Value__c FROM Car__c WHERE Id = :car.Id];
        Decimal expectedTotalBookingValue =  booking.Final_Booking_Price_c;
        Decimal actualTotalBookingValue = updatedCar.Total_Booking__Value__c; 
        System.Assert.areEqual(expectedTotalBookingValue, actualTotalBookingValue, 'Car Booking value is not updated'); 

    }
}
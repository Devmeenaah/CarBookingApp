@isTest
public with sharing class PaymentTransactionTriggerHandlerTest {
    public PaymentTransactionTriggerHandlerTest() {

    }

    @TestSetup
    static void makeData(){
        List<Contact> contacts = TeestDataFactory.createContacts(5);
        List<Car__c> cars = TeestDataFactory.createCars(5);
        List<Booking__c> bookings = TeestDataFactory.createBookings(5, contacts, cars);
    }

    @isTest
    static void testBookingAndPaymentStatus(){
        //create payment transaction method 

        Booking__c bookingRec = [SELECT Id, status_c, payment_status__c FROM Booking__c LIMIT 1];

        //First initial payment transaction
        Payment_Transaction__c initialPayment = new Payment_Transaction__c();
        initialPayment.Booking__c = bookingRec.Id;
        initialPayment.Amount__c = 100;
        initialPayment.Status__c = Constants.SUCCESS;
        initialPayment.Type__c = Constants.TYPE_INITIAL_PAYMENT;
        initialPayment.Transaction_Date__c = Datetime.now();
        insert initialPayment;

        String expectedPaymentStatus = Constants.BOOKING_PARTIAL_PAID;
        String expectedBookingStatus = Constants.BOOKING_CONFIRM_STATUS;

        Booking__c updatedBookingRec = [SELECT Id, status_c, payment_status__c FROM Booking__c WHERE Id = :bookingRec.Id]; 
        Assert.areEqual(expectedPaymentStatus, updatedBookingRec.payment_status__c, 'Payment status is not updated correctly');
        Assert.areEqual(expectedBookingStatus, updatedBookingRec.status_c, 'Booking status is not updated correctly');

        //Remaining Rental payment 
        Payment_Transaction__c remainingRentalPayment = new Payment_Transaction__c();
        remainingRentalPayment.Booking__c = booking.Id;
        remainingRentalPayment.Amount__c = 100;
        remainingRentalPayment.Status__c = Constants.SUCCESS;
        remainingRentalPayment.Type__c = Constants.PAYMENT_PARTIAL_PAID;
        remainingRentalPayment.Transaction_Date__c = Datetime.now();
        insert remainingRentalPayment;

        //Security Deposit payment 
        Payment_Transaction__c securityDepositPayment = new Payment_Transaction__c();
        securityDepositPayment.Booking__c = booking.Id;
        securityDepositPayment.Amount__c = 100;
        securityDepositPayment.Status__c = Constants.SUCCESS;
        securityDepositPayment.Type__c = Constants.TYPE_SECURITY_DEPOSIT;
        securityDepositPayment.Transaction_Date__c = Datetime.now();
        insert securityDepositPayment;

        List<Payment_Transaction__c> transactionCollections = new List<Payment_Transaction__c>{remainingRentalPayment, securityDepositPayment};
        insert transactionCollections;

        Booking__c updatedBookingAfterFullPayment = [SELECT Id, status_c, payment_status__c FROM Booking__c WHERE Id = :bookingRec.Id]; 
        expectedPaymentStatus = Constants.BOOKING_PAID;
        Assert.areEqual(expectedPaymentStatus, updatedBookingAfterFullPayment.payment_status__c, 'Payment status is not updated correctly after full payment');
        
        List<Payment_Transaction__c> securityPaymentTransaction = [SELECT Id, Booking__c, Amount__c, Status__c, Type__c FROM Payment_Transaction__c WHERE Booking__c = :bookingRec.Id AND Type__c = :Constants.TYPE_SECURITY_DEPOSIT];
        delete securityPaymentTransaction;

        Booking__c updatedBookingAfterSecurityDepositRefund = [SELECT Id, status_c, payment_status__c FROM Booking__c WHERE Id = :bookingRec.Id];
        expectedStatusAfterDeletion  = Constants.BOOKING_PARTIAL_PAID;
        Assert.areEqual(expectedStatusAfterDeletion, updatedBookingAfterSecurityDepositRefund.payment_status__c, 'Payment status is not updated correctly after security deposit refund is deleted');
    
    }
}
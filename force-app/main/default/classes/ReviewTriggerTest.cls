@isTest
public with sharing class ReviewTriggerTest {
    List<Contact> contacts;
    List<Car__c> cars;
    List<Booking__c> bookings;
    List<Review__c> reviews;

    @TestSetup
    static void makeData(){
        List<Contact> contacts = TeestDataFactory.createContacts(5);
        List<Car__c> cars = TeestDataFactory.createCars(5);
        List<Booking__c> bookings = TeestDataFactory.createBookings(5, contacts, cars); 
        List<Review__c> reviews =  TeestDataFactory.createReviews(5, contacts, bookings, 4); 
    }

    @isTest
    static void testInsertLowRatingReviewTrigger(){
        List<Contact> contactsList = [SELECT Id FROM Contact where Id in : this.contacts];
        List<Booking__c> bookingList = [SELECT Id FROM Booking__c where Id in : this.bookings];
        List<Car__c> carList = [SELECT Id FROM Car__c where Id in : this.cars];

        List<Review__c> reviewsList = [SELECT Id, Name, Rating__c FROM Review__c where Id in : this.reviews];
    
        List<BookingShar__share> bookingShares = [SELECT Id, ParentId, UserOrGroupId FROM Booking__Share where ParentId in : bookingList];
        System.assertEquals(bookingShares.size() > 0, ' Expected booking shares to be creted for low rating reviews');

        //case should have been created for low review rating, assert case with love review id 
        List<Case> cases = [SELECT Id, Subject, Description FROM Case where  Review_ID__c in : reviewsList];
        System.assertEquals(cases.size() > 0, 'Expected 5 cases to be created for low rating reviews');
    }

     @isTest
    static void testUpdateLowRatingReviewTrigger(){
        List<Contact> contactsList = [SELECT Id FROM Contact where Id in : this.contacts];
        List<Booking__c> bookingList = [SELECT Id FROM Booking__c where Id in : this.bookings];
        List<Car__c> carList = [SELECT Id FROM Car__c where Id in : this.cars];

        List<Review__c> reviewsList = [SELECT Id, Name, Rating__c FROM Review__c where Id in : this.reviews];
    
        List<BookingShar__share> bookingShares = [SELECT Id, ParentId, UserOrGroupId FROM Booking__Share where ParentId in : bookingList];
        System.assertEquals(bookingShares.size() > 0, ' Expected booking shares to be creted for low rating reviews');

        //case should have been created for low review rating, assert case with love review id 
        List<Case> cases = [SELECT Id, Subject, Description FROM Case where  Review_ID__c in : reviewsList];
        System.assertEquals(cases.size() > 0, 'Expected 5 cases to be created for low rating reviews');
    }
}
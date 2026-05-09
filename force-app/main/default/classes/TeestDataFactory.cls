@isTest
public with sharing class TeestDataFactory {
    public TestDataFactory() {

    }

    public  static List<Contact> createContacts(Integer numberOfRecords) {
        List<Contact> contacts = new List<Contact>();
        for (Integer i = 0; i < numberOfRecords; i++) {
            Contact contact = new Contact();
            contact.FirstName = 'TestFirstName' + i;
            contact.LastName = 'TestLastName' + i;
            contact.Email = 'testemail' + i + '@example.com';
            contacts.add(contact);
        }
        insert contacts;
        return contacts;
    }

    public static List<Car__c> createCars(Integer numberOfRecords) {
        List<Car__c> cars = new List<Car__c>();

        for (Integer i = 0; i < numberOfRecords; i++) {
            Car__c car = new Car__c();
            car.Name = 'TestCar' + i;
            car.Model__c = 'Model' + i;
            car.Year__c = 2000 + i;
            car.Model__C = 'Nexon';
            car.FuelType__C = 'Petrol';
            car.Transmission__C = 'Automatic';
            Availability_Status__c = 'Available';
            Rental_Rate_Per_Day__c = 10; 
            Number_of_Booking__c = 0;
            cars.add(car);
        }

        insert cars;
        return cars;
    }

    public static List<Booking__c> createBookings(Integer numberOfRecords, List<Contact> contacts, List<Car__c> cars) {
        List<Booking__c> bookings = new List<Booking__c>();

        for (Integer i = 0; i < numberOfRecords; i++) {
            Contact contact = contacts[Math.mod(i, contacts.size())];
            Booking__c booking = new Booking__c();
            booking.Name = 'TestBooking' + i;
            booking.Contact__c = contact.Id;
            Car aCar = cars[Math.mod(i, cars.size())];
            booking.Car__c = aCar.Id; 
            booking.Start_Date__c = Date.today().addDays(i);
            booking.End_Date__c = Date.today().addDays(i + 1);
            bookings.add(booking);
        }

        insert bookings;
        return bookings;
    }


    public static List<Booking__c> createReviews(Integer numberOfRecords, List<Contact> contacts, List<Booking__c> booking, Integer rating) {
        List<Review__c> reviews = new List<Review__c>();

        for(int i=0; i <numberOfRecords; i++){
            Contact contact = contacts[Math.mod(i, contacts.size())];
            Booking__c aBooking = booking[Math.mod(i, booking.size())];
            Review__c review = new Review__c();
            review.Name = 'TestReview' + i;
            review.Contact__c = contact.Id;
            review.Booking__c = aBooking.Id; 
            review.Rating__c = rating; 
            reviews.add(review);
        }

        insert reviews;

        
        return reviews;
    }


}
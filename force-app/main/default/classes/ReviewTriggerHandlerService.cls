public with sharing class ReviewTriggerHandlerService {
    public ReviewTriggerHandlerService() { }

    public static void createCaseAndTaskForLowReviews(List<Review__c> lowReviews){
       //get the public customer support group and shae the low review cases with the group CUSTOMER_SUPPORT_PUBLIC_GROUP_NAME 
       Group customerSupportGroup = [SELECT Id FROM Group WHERE DeveloperName = :Constants.CUSTOMER_SUPPORT_PUBLIC_GROUP_NAME LIMIT 1];

       //get booking id from each low review 
       Set<Id> bookingIds = new Set<Id>();
       for(Review__c review : lowReviews){
           bookingIds.add(review.Booking__c);
       }

       //before using apex share, get already existingbookingshare for customer group already exist. 
       Set<Id> existingBookingShareIds = new Set<Id>();
       Set<Id> existingBookingShareIds = new Map<Id, Account>(  [SELECT parentId FROM Booking__share where parentId in :bookingIds 
                                                                        and UserOrGroupId = :customerSupportGroup.Id 
                                                                        and RowCause = :Schema.Booking__share.RowCause.Manual]
                                                                ).keySet();
       //remove existng booking share object if it exsits.
       if(!existingBookingShareIds.isEmpty() && bookingIds.containsAll(existingBookingShareIds)){ 
            bookingIds.removeAll(existingBookingShareIds);  
        }
        
        //loop through bookIdS withoug existing bookingShare entry, create bookingshare object entry and bulk insert -- apex sharing 
        List<Booking__Share> unSharedBookingList = new List<Booking__Share>();
        for(Booking__c unSharedBooking : bookingIds){ 
            Booking__Share bookingShare = new Booking__Share();
            bookingShare.ParentId = unSharedBooking.Id;
            bookingShare.UserOrGroupId = customerSupportGroup.Id;
            bookingShare.AccessLevel = 'Read';
            bookingShare.RowCause = Schema.Booking__share.RowCause.Manual;
            unSharedBookingList.add(bookingShare);
        }
        if(!unSharedBookingList.isEmpty()){
            try{
                insert unSharedBookingList; //genereate apex sharing for booking with low reviews 
            }
            catch(DmlException e){
                System.debug('Error occurred while inserting booking shares: ' + e.getMessage());
                Log log = Log.get(); 
                log.publish('Error occurred while inserting booking shares: ' + e.getMessage(), 'Error', 'ReviewTriggerHandlerService');
            }
        }

        //create case for low rating 
        createCaseForLowRaviews(lowReviews); 
    }


    public static void createCaseAndTaskForLowReviews(List<Review__c> lowReviews){
        if(!lowReviews.isEmpty()){
            List<Case> casesToInsert = new List<Case>();
            List<Task> tasksToInsert = new List<Task>();

            for(Review__c review : lowReviews){
                Case caseRecord = new Case();
                caseRecord.Subject = 'Low Rating Review - ' + review.Name;
                caseRecord.Description = 'A review with a low rating of ' + review.Rating__c + ' was submitted. Please follow up with the customer.';
                caseRecord.Status = 'New';
                caseRecord.Origin = 'Review';
                casesToInsert.add(caseRecord);
                caseRecord.RelatedCar__c = review.Booking__r.Car__c;  

            if(!casesToInsert.isEmpty()){
                try{
                    insert casesToInsert; //insert cases for low reviews 
                    for(Case c : casesToInsert){
                        Task taskRecord = new Task();
                        taskRecord.Subject = 'Follow up on low rating review';
                        taskRecord.Description = 'Please follow up on the case related to the low rating review.';
                        taskRecord.Status = 'Not Started';
                        taskRecord.Priority = 'High';
                        taskRecord.WhatId = c.Id; // relate task to the case
                        tasksToInsert.add(taskRecord);
                    }
                    if(!tasksToInsert.isEmpty()){
                        insert tasksToInsert; //insert follow up tasks for support team 
                    }
                }
                catch(DmlException e){
                    System.debug('Error occurred while inserting cases or tasks: ' + e.getMessage());
                    Log log = Log.get(); 
                    log.publish('Error occurred while inserting cases or tasks: ' + e.getMessage(), 'Error', 'ReviewTriggerHandlerService');
                }
            }
        }
    }

    public static void updateCarAveragereRating(List<Review__c> reviews){ 
        Set<Id> bookingIds = new Set<Id>();
        Set<Id> carIds = new Set<Id>();
        Map<Id, Id> carIdToReviewIdMap = new Map<Id, Id>();
        Map<Id, Decimal> carIdToAverageRatingMap = new Map<Id, Decimal>();
        for(Review__c review : reviews){
            bookingIds.add(review.Booking__c);
        }

        Map<Id, Booking__c> bookingIdToCarMap = new Map<Id, Booking__c>([SELECT Id, Car__c FROM Booking__c WHERE Id IN :bookingIds]);
        
        for((Review__c review : reviews){
            Id carId = bookingIdToCarMap.get(review.Booking__c).Car__c;
            carIds.add(carId);
            carIdToReviewIdMap.put(review.Booking__c, carId);
        }

        //get aggregate of rating from booking where car in carIds groupd by car object in booking object. 
        for(List<AggregateResult> aggregate : [SELECT Booking__r.Car__c carId, AVG(Rating__c) avgRating FROM Review__c
                                                  WHERE Booking__r.Car__c IN :carIds GROUP BY Booking__r.Car__c]){ 


            Id carId = (Id) aggregate[0].get('carId');
            Decimal avgRating = (Decimal) aggregate.get('avgRating'); 
            carIdToAverageRatingMap.put(carId, avgRating.round(System.RoundingMode.HALF_UP));
        }


    }

}
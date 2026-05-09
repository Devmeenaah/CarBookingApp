public with sharing class ReviewTriggerHandler extends TriggerHandler   {
    override public void afterInsert(){ 
        List<Review__c> reviews = (List<Review__c>) Trigger.new; 
        List<Review__c> lowReviews = new List<Review__c>();

        for(Review__c review : reviews){
            if(review.Rating__c < Constants.LOW_RATING_THRESHOLD){
                lowReviews.add(review);
            }
        }
        if(!lowReviews.isEmpty()){ 
            //when review is low. - create a case and a follow up task for the support team. 
            ReviewTriggerHandlerService.createCaseAndTaskForLowReviews(lowReviews);
        }
        ReviewTriggerHandlerService.updateCarAveragereRating(reviews); //update the average rating of the car after new review is added.    
         
    }

    override public void afterUpdate(){
        List<Review__c> reviews = (List<Review__c>) Trigger.new; 
        List<Review__c> lowReviews = new List<Review__c>();
        for(Review__c review : reviews){
            Integer oldRating = Trigger.oldMap.get(review.Id).Rating__c;
            Integer newRating = review.Rating__c;

            if(newRating != oldRating && newRating < Constants.LOW_RATING_THRESHOLD){
                lowReviews.add(review);
            }
            if(newRating != oldRating){
                //if rating has changed, update the average rating of the car. 
                ReviewTriggerHandlerService.updateCarAveragereRating(reviews); 
            }

        }

        if(!lowReviews.isEmpty()){ 
            ReviewTriggerHandlerService.createCaseAndTaskForLowReviews(lowReviews);
        }
    }
}
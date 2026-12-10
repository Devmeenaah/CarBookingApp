public with sharing class PaymentTransactionTriggerHandlerService {
    public static void handlePaymentTransactions(List<Payment_Transaction__c> paymentTransactions) {

        //get all affected booking IDs. 
        Set<Id> bookingIds = new Set<Id>(); 
        List<Booking__c> bookingToUpdate = new List<Booking__c>();

        for(Payment_Transaction__c pt : paymentTransactions){
            bookingIds.add(pt.Booking__c); 
        }
        //type of payment transation 
        Set<String> paymeentTransactionsType  = new Set<String>();
        paymeentTransactionsType.add(Constants.TYPE_INITIAL_PAYMENT);
        paymeentTransactionsType.add(Constants.TYPE_SECURITY_DEPOSIT);
        paymeentTransactionsType.add(Constants.TYPE_PARTIAL_PAYMENT);


        List<Booking__c> bookingList = [SELECT Id, Status__c, Payment_Status__c, Final_Booking_Price__c, Security_Deposit__c, (select id, Amount__c, Type__c, Status__c from Payment_Transactions__r where status__c = 'Success' and Type__c in :paymeentTransactionsType) FROM Booking__c  WHERE id IN :bookingIds];
        System.debug('bookingList: ' + bookingList);

        for(Booking__c booking : bookingList){
            Decimal initialPayment = 0; 
            Decimal partialPayment = 0; 
            Decimal securityPayment = 0; 
            
            for(Payment_Transaction__c pt : booking.Payment_Transactions__r){
                if(pt.Type__c == Constants.TYPE_INITIAL_PAYMENT){
                    initialPayment += pt.Amount__c; 
                } else if(pt.Type__c == Constants.TYPE_PARTIAL_PAYMENT){
                    partialPayment += pt.Amount__c; 
                } else if(pt.Type__c == Constants.TYPE_SECURITY_DEPOSIT){
                    securityPayment += pt.Amount__c; 
                }
            }

            System.debug('initialPayment: ' + initialPayment);
            System.debug('partialPayment: ' + partialPayment);
            System.debug('securityPayment: ' + securityPayment);

            //update payment and booking status 
            booking.Payment_Status__c = calculatePaymenStatus(initialPayment, partialPayment, securityPayment, booking.Final_Booking_Price__c, booking.Security_Deposit__c);
            booking.Status__c = calculateBookingStatus(initialPayment, partialPayment, securityPayment, booking.Status__c);

            bookingToUpdate.add(booking);

        }

        if(!bookingToUpdate.isEmpty()){
            try{ 
                update bookingToUpdate;
            }catch (Exception ex){
                System.debug('Error updating bookings: ' + ex.getMessage());

                Log logger = Log.get();
                logger.publish('Error while updating payment.booking object: ' + ex.getMessage());

            }
        }
    }


    public static String calculatePaymenStatus(Decimal initialPayment, Decimal partialPayment, Decimal securityPayment, 
                                            Decimal finalBookingPrice, Decimal securityDeposit){

        if(initialPayment < 0 || partialPayment < 0 || securityPayment < 0){
            return  Constants.TYPE_PAYMENT_PENDING;
        }
        Decimal totalRentalPayment = initialPayment + partialPayment;
        Boolean isTotalRentalPaymentMet = finalBookingPrice != null && totalRentalPayment >= finalBookingPrice;
        Boolean isSecurityDepositMet = securityDeposit != null &&   securityDeposit  <= securityPayment;

        if(isTotalRentalPaymentMet && isSecurityDepositMet){
            return Constants.PAYMENT_PAID; 
        } else {
            return  Constants.PAYMENT_PARTIAL_PAID;
        }
    }

    public static String calculateBookingStatus(Decimal initialPayment, Decimal partialPayment, Decimal securityPayment, 
                                                String currentBookingStatus){
        if(currentBookingStatus == Constants.BOOKING_PAYMENT_PENDING && (initialPayment > 0 || partialPayment > 0 || securityPayment > 0)){
            return Constants.BOOKING_CONFIRM_STATUS;
        }else {
            return currentBookingStatus; 
        }

    }  
    
   
}
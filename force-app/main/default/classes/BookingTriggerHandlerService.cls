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

    //generate a alphabet loop up map with the alphabet as key and the corresponding number as value
    public static Map<String, Integer> generateAlphabetLookupMap() {
        Map<String, Integer> alphabetLookupMap = new Map<String, Integer>();
        for(Integer i = 0; i < 26; i++) {
            String alphabet = String.fromCharArray(new List<Integer>{65 + i});
            alphabetLookupMap.put(alphabet, i + 1); 
        }
        return alphabetLookupMap;
    }

public static String expandRanges(String spec) {
    if (String.isBlank(spec)) {
        return '';
    }

    List<String> alphabets = new List<String>();
    for (Integer i = 0; i < 26; i++) {
        alphabets.add(String.fromCharArray(new List<Integer>{97 + i}));
    }

    String normalizedSpec = spec.toLowerCase();
    String expanded = '';

    // Each range is encoded as start-end; ranges may be concatenated (a-cx-z).
    for (Integer i = 0; i < normalizedSpec.length(); i += 3) {
        if (i + 2 >= normalizedSpec.length()
            || normalizedSpec.substring(i + 1, i + 2) != '-') {
            throw new StringException('Ranges must use start-end pairs, e.g. a-e or a-cx-z.');
        }

        Integer startIndex = alphabets.indexOf(normalizedSpec.substring(i, i + 1));
        Integer endIndex = alphabets.indexOf(normalizedSpec.substring(i + 2, i + 3));
        if (startIndex == -1 || endIndex == -1) {
            throw new StringException('Range endpoints must be letters A-Z.');
        }

        if (startIndex < endIndex) {
            for (Integer j = startIndex + 1; j < endIndex; j++) {
                expanded += alphabets[j];
            }
        } else if (startIndex > endIndex) {
            for (Integer j = startIndex - 1; j > endIndex; j--) {
                expanded += alphabets[j];
            }
        }
    }

    return expanded;
} 


// 
public static Decimal openAmountSpread() {
	// Write your code here to return the gap between the largest and smallest open Amount
	List<AggregateResult> ar = [SELECT MAX(Amount) maxAmount, MIN(Amount) minAmount 
															WHERE Amount != null AND IsClosed = false];

 	if( ar != null && ar.size() > 0){ 
		Decimal maxAmount =  (Decimal)ar[0].get('maxAmount'); 
		Decimal minAmount =  (Decimal)ar[0].get('minAmount'); 

		return (maxAmount - minAmount);
	}

	return Decimal.valueOf(0);
} 
 
  


//squeeze repeat 
public static String squeezeRepeats(String text) {
	//handle empty string
	if(String.isBlank(text)) { return ''; }  
	
	//concatenate characters, start with an empty string
	String result = ''; 

	//append first char and ignore first character when processing
	result+=text.substring(0,1);

	for (Integer i = 0; i < text.length(); i++) {
		if(i != 0){ 
			if(text.charAt(i) != text.charAt(i - 1)){ 
				result+=text.substring(i,i+1); 
			}
		}
	}

	return result;
}


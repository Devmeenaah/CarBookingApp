trigger updatePhoneNumberTrigger on SOBJECT (before insert, after update) {
    //update contact phone number if account phone number is update 

    Set<Account> updatedAccount = Trigger.newMap.Id();  
    Set<Account> oldAccount = Trigger.oldMap.Id();

    for()
}
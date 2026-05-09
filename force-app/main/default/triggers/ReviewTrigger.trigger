trigger ReviewTrigger on Review__c (before insert, after update) {
        new metadataTriggerHandler().run();
}
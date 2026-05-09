public with sharing class getAccounTS {

    @AuraEnabled
    public static List<Account> getFiveTopAccounts(){
        try {
            return [Select Id, Name from Account order by Id Limit 5 ]; 
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    } 


    //javascript --accountlist.js 

    export default class AccountList extends LightningElement {
        @track accounts; 
        @track error; 

        recordLimit = 5; 

        @wire(getFiveTopAccounts, { limit: '$recordLimit' }); 
        accoutToDisplay { 
            if(null != data){ 
                this.account = data; 
                this.error  = undefined; 
            } else{ 
                //throw error 
                this.error = error;
            }

        }


    }
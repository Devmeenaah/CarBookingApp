public with sharing class integrationHelper {
    public integrationHelper() {
        /** 
        deserializeStrict -> fail when the JSON string contains unknown properties while converting to an apex object. 
        */
        //below will fail 
        //jsonString = '{"name":"John","age":30,"city":"New York",nonExistingProperty:"test"}';
        //JSON.deserializeStrict(YourClass.class, jsonString); 
        
        //deserializeUntype 
        //typecast the json string a generic object and string, allows for flexibility of fields 
        //below will work 
        //Map<String, Object> obj = (Map<String, Object>) JSON.deserializeUntyped('{"name":"John","age":30,"city":"New York",nonExistingProperty:"test"}');
        
        //deserialize -> will ignore unknown properties while converting to an apex object. 
                        //does not fail in the presence of unknown property but does not allow for flexibility of fields.
    }
}
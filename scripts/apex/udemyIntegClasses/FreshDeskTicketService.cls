/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : FreshDeskTicketService
 * Author          : <YourName>
 * Created Date    : Dec 15, 2026
 * Last Modified By: <YourName>
 * Last Modified On: Dec 15, 2026
 * Description     : This class implements for......
 *  
 * Change History  :
 *  Date          │   Author     │   Change
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 *  Dec 15, 2026  │ <YourName>   │ Initial version
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 */

public class FreshDeskTicketService {

	public static String ENDPOINT = 'an//endpoint//dont-have-one'; //improve to be a custom setting from sandbox?
	
	public  HttpResponseWrapper createFreshDeskTicket(Map<String, Object> params) {
        String key = 'get from custom key in sandbox?';
        Blob headerValue = Blob.valueOf(key);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue); 

       HttpRequest req = getHttpReq('POST', ENDPOINT, authorizationHeader, 'application/json');  

        //creat a map of string,object including all required field for creating a body request object 
        Map<String, Object> requestBodyMap = new Map<String, Object>();
        requestBodyMap.put('priority', 1);
        requestBodyMap.put('subject', 'Test Ticket');
        requestBodyMap.put('description', 'This is a test ticket created via API');
        requestBodyMap.put('email', 'user@example.com');

        //Using multi-line string literal for better readability
        String requestBody = '''
            {  
                "priority": 1,
                "subject": "Test Ticket", 
                "description": "This is a test ticket created via API", 
                "email": "user@example.com"
            }
        '''.template(params); 
        req.setBody(requestBody);

        HttpResponseWrapper wrapper = new HttpResponseWrapper(); //prepare wrapper response
        Http httpObj = new Http();

        try{ 
            HttpResponse httpRes = httpObj.send(req);
            System.debug('Response Status: ' + httpRes.getStatus());
            System.debug('Response Body: ' + httpRes.getBody());
            //check status code is 200 or 201
                //then handle response as succsess 
            //else handle response as failed
                //populate wrapper class. 
            if(httpRes.getStatusCode() == 200 || httpRes.getStatusCode() == 201){
                wrapper.isSuccess = true; 
                wrapper.statusCode = httpRes.getStatusCode();
                wrapper.message = 'Http response was successfull.'; 
            }else{ 
                wrapper.isSuccess = false; 
                wrapper.statusCode = httpRes.getStatusCode();
                wrapper.message = 'HttpResponse was not 200 or 201.'; 
            }
        }catch(System.CalloutException e) {
            System.debug('Callout error: ' + e.getMessage());

            wrapper.isSuccess = false; 
            wrapper.statusCode = 400; 
            wrapper.message = ''; 
            wrapper.errorMessage = 'Message '+e.getMessage() + ' Line Number'+e.getLineNumber()+' Cause '+e.getCause(); 
        }catch(System.Exception e) {
            System.debug('Unexpected error: ' + e.getMessage());

            wrapper.isSuccess = false; 
            wrapper.statusCode = 400; 
            wrapper.errorMessage = 'Message '+e.getMessage() + ' Line Number'+e.getLineNumber()+' Cause '+e.getCause(); 
        }

        return wrapper; 
    }
	
    public void getFreshDeskContacts(){
        List<Contact> contacts = new List<Contact>();
        String key = 'get from custom key in sandbox?';
        Blob headerValue = Blob.valueOf(key);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue); 

        HttpRequest req =  getHttpReq('GET', ENDPOINT+'/api/v2/contact_fields', authorizationHeader, 'application/json'); 

        try{ 
            HttpResponse response = (new Http().send(req));
            if(response.getStatusCode() == 200 || response.getStatusCode() == 201){ 
                List<FreshDeskContactWrapper> freshDeskContacts  = (List<FreshDeskContactWrapper> ) System.JSON.deserialize(response.getBody(), List<FreshDeskContactWrapper>.class);
                
                if(freshDeskContacts.size() > 0){ 
                    for(FreshDeskContactWrapper aFreshDeskContactWrapper : freshDeskContacts) { 
                        //convert to contact object and add to result 
                        Contact aContact = new Contact(
                            FirstName = aFreshDeskContactWrapper.first_name, 
                            LastName = aFreshDeskContactWrapper.last_name, 
                            Phone = aFreshDeskContactWrapper.phone,
                            Email = aFreshDeskContactWrapper.email, 
                            Title = aFreshDeskContactWrapper.job_title //create freshdeskid field and update code to 'freshdesk__c = aFreshDeskContactWrapper.id'
                        );
                        contacts.add(aContact);
                    }
                    upsert contacts; //update to upsert by freshdesk_id 
                }
            }else{
                System.debug('Error occured with status code '+response.getStatusCode() );
            }
        }catch(System.CalloutException ex){ 
            //handle callout exception
        }catch(System.Exception ex){ 
            //handle other types of exception 
        }
    } 


    public HttpRequest getHttpReq(String methodType, String endpoint, String authorizationHeader, String applicationType){
        String key = 'get from custom key in sandbox?';
        Blob headerValue = Blob.valueOf(key);
        authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue); 

        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setMethod(methodType);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type', applicationType);

        return req;
    }
}
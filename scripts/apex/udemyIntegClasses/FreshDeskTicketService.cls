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
	
	public static void createFreshDeskTicket(Map<String, Object> params) {
        String key = 'get from custom key in sandbox?';
        Blob headerValue = Blob.valueOf(key);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue); 

        HttpRequest req = new HttpRequest();
        req.setEndpoint(ENDPOINT);
        req.setMethod('POST');
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type', 'application/json');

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

        Http httpObj = new Http();

        try{ 
            HttpResponse res = httpObj.send(req);
            System.debug('Response Status: ' + res.getStatus());
            System.debug('Response Body: ' + res.getBody());
        }catch(System.CalloutException e) {
            System.debug('Callout error: ' + e.getMessage());
        }catch(System.Exception e) {
            System.debug('Unexpected error: ' + e.getMessage());
        }
    }
	

}
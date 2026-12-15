/**
 * ――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
 * Class Name      : FreshDeskTicketController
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

public class FreshDeskTicketController {

	@AuraEnabled
	public static void createTicket(Map<String, Object> ticketInformation) {
		//handle bad input 
		if(ticketInformation == null) { return; }
		//call service class 
		System.debug(ticketInformation);
		FreshDeskTicketService.createFreshDeskTicket(ticketInformation);
		
	}

}
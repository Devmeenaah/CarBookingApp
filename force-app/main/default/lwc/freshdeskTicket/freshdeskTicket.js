import { LightningElement } from 'lwc';
import createFreshDeskTicket from '@salesforce/apex/FreshDeskTicketController.createTicket';

export default class FreshDeskTicket extends LightningElement {
    //store all ticket information from one session in a file object 
    ticketInformation = { 
        'Status' : '2'
    };

    //get look up for Type
    get typeOptions(){ 
        return [
            {label: 'Incident', value: 'Incident'}, 
            {label: 'Problem', value: 'Problem'}
        ]
    }

    //get look up for Staus
    get statusOptions(){ 
        return [
            {label: 'Open', value: '2'},
            {label: 'Pending', value: '3'},
            {label: 'Resolved', value: '4'},
            {label: 'Close', value: '5'}

        ]
    }

    //get look up for Staus
    get priorityOptions(){ 
        return [
            {label: 'Low', value: '1'},
            {label: 'Medium', value: '2'},
            {label: 'High', value: '3'},
            {label: 'Urgent', value: '4'}
        ]
    }

    //get look up for Staus
    get sourceOptions(){ 
        return [
            {label: 'Email', value: '1'}, 
            {label: 'Portal', value: '2'},
            {label: 'Phone', value: '3'},
            {label: 'Chat', value: '7'}, 
            {label: 'Feedback Widget', value: '9'}, 
            {label: 'Outbound Email', value: '10'
            } 
        ]
    }

    handleClick(event){  
        event.preventDefault(); 

        try{ 
            const allValidInputs = [...this.template.querySelectorAll('lightning-textarea, lightning-combobox, lightning-input'),].reduce((validSoFar, inputCmp) => { 
                                    inputCmp.reportValidity();
                                    return validSoFar && inputCmp.checkValidity();
             }, true);
            if(allValidInputs){ 
                console.log('All Valid, ready to submit'); 
                //alert("All input parameters are valid."); 
                createFreshDeskTicket({ 
                    params: this.ticketInformation
                })
                 .then(response => {
                    console.log('createFreshDeskTicket done.');
                    console.log(response)

                 })
                 .catch(error => {
                    console.log(error);
                 });

            }
        }catch(e){ 
            console.error("Actual Error:", e.message, e.stack);
        } 
    }

    handleInputChange(event){ 
        let name = event?.target?.name; 
        let value = event?.target?.value; 
        this.ticketInformation[name] = value; 

        console.log("values from handleInputChange"); 
        console.log(`${this.ticketInformation.Status} ${this.ticketInformation.Status} ${this.ticketInformation.Priority} ${this.ticketInformation.Source}`);
    }

}
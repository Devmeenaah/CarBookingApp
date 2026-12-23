import { LightningElement } from 'lwc';

const NOTES = [
    { id: '1', title: 'Groceries' },
    { id: '2', title: 'Standup' },
    { id: '3', title: 'Invoices' }
];

export default class Challenge extends LightningElement {
    removed = [];

    get visibleNotes() {
        // TODO: Hide the notes whose ids are on the deleted stack
         return NOTES.filter((note) => !this.removed.includes(note.id));
    }

    get undoDisabled() {
        // TODO: Disable undo while nothing has been deleted
        return this.removed.length === 0 ? true : false;
    }

    get statusLabel() {
        // TODO: Report the visible count and the deleted count
        return `${NOTES.length - this.removed.length} notes, ${this.removed.length} deleted`;
    }

    handleDelete(event) { 
        var id = event.target.dataset.id;   
        
        this.removed = [...this.removed, id];  //this shou
    }

    handleUndo(event) { 
        this.removed = this.removed.slice(0,-1); 
   }
}

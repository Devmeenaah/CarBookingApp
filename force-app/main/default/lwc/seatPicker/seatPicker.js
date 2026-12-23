import { LightningElement } from 'lwc';
/*** 
 * 
Practice
Learn
Community



Cloud Code Academy logo

A

Toggle Sidebar
Daily Challenge
Seat Picker
516
#57
15
8h 11m 31s
Toggle AI Assistant
Question
Hints
Solutions
Build a seat picker! A small seating grid lets a visitor choose any free seat, change their mind, and start over.

There are six seats in a fixed order, and two of them are already taken:

A1  free
A2  taken
A3  free
B1  free
B2  free
B3  taken
Render a <div class="seats"> holding one <button class="seat"> per seat, in the order above. Each button carries data-seat set to its label and shows that label as its text.

A seat that is already taken carries the class seat taken and the disabled attribute, and can never be chosen. A seat the visitor has chosen carries the class seat selected. Every other seat carries just seat. Templates cannot compute a class inline, so map the classes in a getter.

Clicking a free seat chooses it; clicking a chosen seat gives it back up.

Render a <p class="summary"> whose text is exactly Selected:  followed by the chosen seat labels joined with ,  in seating order, not in click order — for example Selected: A1, B2. While nothing is chosen the text is exactly Selected: none.

Finally render a <button class="reset">Clear selection</button> that gives up every chosen seat at once.

Examples:

Initial render:
<button class="seat" data-seat="A1">A1</button>
<button class="seat taken" data-seat="A2" disabled>A2</button>
<button class="seat" data-seat="A3">A3</button>
<button class="seat" data-seat="B1">B1</button>
<button class="seat" data-seat="B2">B2</button>
<button class="seat taken" data-seat="B3" disabled>B3</button>
<p class="summary">Selected: none</p>

Click A1, then B2        -> <p class="summary">Selected: A1, B2</p>
Click B2, then A1        -> <p class="summary">Selected: A1, B2</p>
Click A1, B2, then A1    -> <p class="summary">Selected: B2</p>
Click A1, A3, then Clear -> no seat carries the selected class
challenge.js
challenge.html
challenge.css
LWC
Reset
Run & Test
17181314151691011125678123419202122
import { LightningElement } from 'lwc';

const SEATS = [
    { label: 'A1', taken: false },
    { label: 'A2', taken: true },
    { label: 'A3', taken: false },
    { label: 'B1', taken: false },
    { label: 'B2', taken: false },
    { label: 'B3', taken: true }
];
…
    handleReset(event) {
        // TODO: Give up every chosen seat
        this.chosen = [];
    }
}

console
1 of 1
Preview

Press Run & Test to compile and preview your component.
Test results
Tests run automatically after each compile.



Expected only B2 to carry the selected class after clearing and choosing again but got: no selected seat








 */
const SEATS = [
    { label: 'A1', taken: false },
    { label: 'A2', taken: true },
    { label: 'A3', taken: false },
    { label: 'B1', taken: false },
    { label: 'B2', taken: false },
    { label: 'B3', taken: true }
];

export default class Challenge extends LightningElement {
    chosen = [];

    get seatButtons() {
        // TODO: Give a chosen seat the class 'seat selected'
        return SEATS.map((seat) => ({
            label: seat.label,
            taken: seat.taken,
            cssClass: seat.taken
                ? 'seat taken'
                : this.chosen.includes(seat.label)
                  ? 'seat selected'
                  : 'seat'
        }));
    }

    get summaryLabel() {
        // TODO: List the chosen seats in seating order, or report none
        let seats = SEATS.filter((seat) => this.chosen.includes(seat.label)); 

        //console.log(seats); 
        if (seats.length === 0) { 
            return 'Selected: none';
        }
        if (seats.length === 1) {
            return  `Selected: ${seats[0].label}`;
        }
        return `Selected: ${seats.map(aSeat => aSeat.label).join(', ')}`;
    }

    handleSeat(event) {
        // TODO: Choose the clicked seat when it is free, and give it back up when it is already chosen
        // Expected only B2 to carry the selected class after clearing and choosing again but got: no selected seat

        const seatLabel = event.target.dataset.seat;
        const seat = SEATS.find((seat) => seat.label === seatLabel);

        if (seat.taken) {
            return;
        }

        if (this.chosen.includes(seatLabel)) {
            this.chosen = this.chosen.filter((label) => label !== seatLabel);
        } else {
            this.chosen = [...this.chosen, seatLabel];
        }
    }

    handleReset(event) {
        // TODO: Give up every chosen seat

        this.chosen = [];
     }
}

import { LightningElement } from 'lwc';

const PHASES = [
    { color: 'red', label: 'Stop' },
    { color: 'amber', label: 'Get ready' },
    { color: 'green', label: 'Go' }
];

export default class Challenge extends LightningElement {
    phase = 0;

    get lamps() {
        // TODO: Give the lamp for the current phase the class 'lamp on'
        return PHASES.map((entry, index) => ({
            color: entry.color,
            cssClass: index === this.phase ? 'lamp on' : 'lamp'
        }));
    }

    get phaseLabel() {
        // TODO: Report the label of the current phase
        return PHASES[this.phase].label;
    }

    handleNext(event) {
        // TODO: Advance to the next phase, wrapping from Go back to Stop
        this.phase = (this.phase + 1) % PHASES.length;
    }

    handleReset() {
        // TODO: Go back to the first phase
        this.phase = 0;
    }
}

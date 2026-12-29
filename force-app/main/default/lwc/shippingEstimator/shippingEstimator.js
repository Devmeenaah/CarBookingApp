import { LightningElement } from 'lwc';

const BASE = 5;
const PER_KG = 1.5;
const SURCHARGE = 10;
const MULTIPLIERS = { standard: 1, express: 2, overnight: 3 };

export default class Challenge extends LightningElement {
    weight = 0;
    speed = 'standard';

    get isHeavy() {
        // TODO: Report whether the weight is over 20
        return this.weight > 20;
    }

    get costLabel() {
        // TODO: Apply the speed multiplier and the heavy parcel surcharge
        const baseCost = BASE + PER_KG * this.weight;
        const speedMultiplier = MULTIPLIERS[this.speed];
        const totalCost = baseCost * speedMultiplier + (this.isHeavy ? SURCHARGE : 0);
        return 'Cost: $' + totalCost.toFixed(2);
    }

    handleWeight(event) {
        // TODO: Store the weight, treating an empty box as zero
        this.weight = Number(event.target.value) || 0;
    }

    handleSpeed(event) {
        // TODO: Store the chosen speed
        this.speed = event.target.value;
    }
}

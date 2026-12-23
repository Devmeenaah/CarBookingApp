import { createElement } from '@lwc/engine-dom';
import SeatPicker from 'c/seatPicker';

describe('c-seat-picker', () => {
    afterEach(() => {
        // The jsdom instance is shared across test cases in a single file so reset the DOM
        while (document.body.firstChild) {
            document.body.removeChild(document.body.firstChild);
        }
    });

    it('marks only the newly chosen seat after clearing a previous selection', async () => {
        const element = createElement('c-seat-picker', {
            is: SeatPicker
        });
        document.body.appendChild(element);

        element.shadowRoot.querySelector('[data-seat="A1"]').click();
        element.shadowRoot.querySelector('[data-seat="A3"]').click();
        element.shadowRoot.querySelector('.reset').click();
        element.shadowRoot.querySelector('[data-seat="B2"]').click();
        await Promise.resolve();

        const selectedSeats = element.shadowRoot.querySelectorAll('.seat.selected');
        expect(selectedSeats).toHaveLength(1);
        expect(selectedSeats[0].dataset.seat).toBe('B2');
        expect(element.shadowRoot.querySelector('.summary').textContent).toBe('Selected: B2');
    });
});
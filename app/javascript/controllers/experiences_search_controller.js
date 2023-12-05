import { Controller } from '@hotwired/stimulus'
import { Datepicker } from 'vanillajs-datepicker';

export default class extends Controller {
  static targets = [ 'delivery_date', 'delivery_time'];
  connect() {
    const delivery_datePicker = new Datepicker(this.delivery_dateTarget, {
      minDate: this.element.dataset.defaultDeliveryDate
    });
  }
}
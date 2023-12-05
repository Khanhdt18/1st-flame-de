import { Controller } from '@hotwired/stimulus'
import { Datepicker } from 'vanillajs-datepicker';
import { isEmpty } from 'lodash-es';
import Swal from 'sweetalert2';

export default class extends Controller {
  static targets = ['unavailable_date'];
  
  connect() {
    console.log('defaultDeliveryDate: ', this.element.dataset.defaultDeliveryDate);
    const calendar = document.getElementById('calendar');
    const current_month_datePicker = new Datepicker(this.unavailable_dateTarget, {
      format: "mm/dd/yyyy",
      minDate: this.element.dataset.defaultDeliveryDate,
      datesDisabled: (this.element.dataset.disableDates).match(/\d{2}([\/.-])\d{2}\1\d{4}/g)
    });
  }

  buildReservationParams(){
    const params = {
      unavailable_date: this.unavailable_dateTarget.value,
    };

    const searchParams = new URLSearchParams(params);
    return searchParams.toString();
  }

  buildSubmitUrl() {
    return `/client/calendar/new?${this.buildReservationParams()}`;
  }
  submitUnavailableDates() {
    if (isEmpty(this.unavailable_dateTarget.value)) {
      Swal.fire({
        text: 'Please fill in unavailable date', 
        icon: 'error'
      });
      
      return;
    }
    
    Turbo.visit(this.buildSubmitUrl());
  } 
}

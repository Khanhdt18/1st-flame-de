import { Controller } from '@hotwired/stimulus'
import { Datepicker } from 'vanillajs-datepicker';
import { isEmpty } from 'lodash-es';
import Swal from 'sweetalert2';

export default class extends Controller {
  static targets = ['delivery_date','delivery_time','price', 'quantity', 'subtotal', 'serviceFee','deliveryFee', 'total'];
  
  connect() {
    console.log('defaultDeliveryDate: ', this.element.dataset.defaultDeliveryDate);
    console.log('disableDates: ',  (this.element.dataset.disableDates).match(/\d{2}([\/.-])\d{2}\1\d{4}/g));
    const delivery_datePicker = new Datepicker(this.delivery_dateTarget, {
      format: "mm/dd/yyyy",
      minDate: this.element.dataset.defaultDeliveryDate,
      datesDisabled: (this.element.dataset.disableDates).match(/\d{2}([\/.-])\d{2}\1\d{4}/g)
    });

    // delivery_datePicker.setOptions({
    //  minDate: '12/25/2022'
    // });

    // delivery_datePicker.setOptions({
    //  minDate: '12/28/2022'
    // });
    this.updateSubtotal()
    this.updateTotal()
  }
  calculateSubtotal() {
    return (+this.quantityTarget.value * +this.element.dataset.price);
  }

  updateSubtotal() {
    this.subtotalTarget.textContent = this.calculateSubtotal();
    this.subtotalTarget.value = this.calculateSubtotal();
    this.updateTotal()
  }

  calculateTotal() {
    return (+this.element.dataset.deliveryFee + +this.element.dataset.serviceFee + +this.subtotalTarget.value);
  }

  updateTotal() {
    this.totalTarget.textContent = this.calculateTotal();
  }


  buildReservationParams(){
    const params = {
      delivery_date: this.delivery_dateTarget.value,
      delivery_time: this.delivery_timeTarget.value,
      price: this.element.dataset.price,
      quantity: this.quantityTarget.value,
      subtotal: this.calculateSubtotal(), 
      service_fee: this.element.dataset.serviceFee,
      delivery_fee: this.element.dataset.deliveryFee,
      total: this.calculateTotal(),
    };

    const searchParams = new URLSearchParams(params);
    return searchParams.toString();
  }
  
  buildSubmitUrl(submitUrl) {
    return `${submitUrl}?${this.buildReservationParams()}`;
  }

  submitReservationComponent(e) {
    if (isEmpty(this.delivery_dateTarget.value) || isEmpty(this.delivery_timeTarget.value)) {
      Swal.fire({
        text: 'Please fill in delivery date and delivery time', 
        icon: 'error'
      });
      
      return;
    }
    e.preventDefault();
    Turbo.visit(this.buildSubmitUrl(e.target.dataset.submitUrl));
  }  

}

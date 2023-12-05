import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['delivery_date','delivery_time', 'price','quantity', 'subtotal','serviceFee','deliveryFee', 'total'];
  

  buildReservationParams(){
    const params = {
      delivery_date: this.element.dataset.deliveryDate,
      delivery_time: this.element.dataset.deliveryTime,
      price: this.element.dataset.price,
      quantity: this.element.dataset.quantity,
      subtotal: this.element.dataset.subtotal, 
      service_fee: this.element.dataset.serviceFee,
      delivery_fee: this.element.dataset.deliveryFee,
      total: this.element.dataset.total,
    };
    
    const searchParams = new URLSearchParams(params);
    return searchParams.toString();
  }
  
  buildBackSubmitUrl(backSubmitUrl) {
    return `${backSubmitUrl}?${this.buildReservationParams()}`;
  }
 
  submitBackReservationComponent(e) {

    Turbo.visit(this.buildBackSubmitUrl(e.target.dataset.backSubmitUrl));
  }  
  
}


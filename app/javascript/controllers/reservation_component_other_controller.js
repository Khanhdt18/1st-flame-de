import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['delivery_date','delivery_time','price', 'quantity', 'subtotal', 'serviceFee','deliveryFee', 'total', 'delivery_first_name',
                    'delivery_last_name','delivery_address_1','delivery_address_2','delivery_city','delivery_zip_code','delivery_phone_number'];
 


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
      delivery_first_name: this.delivery_first_nameTarget.value,
      delivery_last_name: this.delivery_last_nameTarget.value,
      delivery_address_1: this.delivery_address_1Target.value,
      delivery_address_2: this.delivery_address_2Target.value,
      delivery_city: this.delivery_cityTarget.value,
      delivery_zip_code: this.delivery_zip_codeTarget.value,
      delivery_phone_number: this.delivery_phone_numberTarget.value,
    };

    const searchParams = new URLSearchParams(params);
    return searchParams.toString();
  }
  
  buildOtherSubmitUrl(otherSubmitUrl) {
    return `${otherSubmitUrl}?${this.buildReservationParams()}`;
  }
 
  submitOtherReservationComponent(e) {

    Turbo.visit(this.buildOtherSubmitUrl(e.target.dataset.otherSubmitUrl));
  }  
}


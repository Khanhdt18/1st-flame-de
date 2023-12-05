import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  submitButtonClass = 'mt-4 w-full rounded-md border border-transparent bg-indigo-600 py-3 px-4 text-base font-medium text-white shadow-sm hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2 focus:ring-offset-gray-500'
  
  connect(){
    this.getStripeFormLabel().classList.add('hidden');
    this.getStripeCardElement().classList.add('mt-4');
    this.getStripeSubmitBotton().className += this.submitButtonClass;
  }

  getStripeCardElement() {
    return document.getElementById('card-element');
  }
  getStripeSubmitBotton() {
    return document.querySelector('#stripe-form input[type="submit"]');
  }

  getStripeFormLabel() {
    return document.querySelector('label[for="card_element"]');
  }
}
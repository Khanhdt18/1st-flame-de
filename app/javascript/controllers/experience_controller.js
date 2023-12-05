import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  readDescription(e) {
    e.preventDefault();

    document.getElementById('experience-description-trigger').click();
  }
  readIntroduction(e) {
    e.preventDefault();

    document.getElementById('provider-introduction-trigger').click();
  }

}

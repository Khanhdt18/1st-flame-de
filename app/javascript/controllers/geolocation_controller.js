import { Controller } from '@hotwired/stimulus'
import { getDistance, convertDistance } from 'geolib';
import { isEmpty } from 'lodash-es';

export default class extends Controller {
  static targets = ['experience'];
  
  connect() {
    if (isEmpty(this.element.dataset.latitude) && isEmpty(this.element.dataset.longitude)) {
      window.navigator.geolocation.getCurrentPosition((position) => {
        this.setUserCoordinates(position.coords);
        this.setDistanceText()
      });
    } else {
      this.setDistanceText();
    }
  }

  setUserCoordinates(coordinates) {
    this.element.dataset.latitude = coordinates.latitude;
    this.element.dataset.longitude = coordinates.longitude;
  }
  
  getUserCoordinates() {
    return {
      latitude: this.element.dataset.latitude, 
      longitude: this.element.dataset.longitude,
    };
  }
  
  setDistanceText() {
    this.experienceTargets.forEach((experienceTarget) => {
      let distanceFrom = getDistance(
        this.getUserCoordinates(),
        { latitude: experienceTarget.dataset.latitude, longitude: experienceTarget.dataset.longitude },
      );
      
      experienceTarget.querySelector('[data-distance-away]').innerHTML = `${Math.round(convertDistance(distanceFrom, 'km'))} kilometers away`;
    });
  }
}

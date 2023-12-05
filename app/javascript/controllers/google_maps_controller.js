import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['map', 'experience'];

  connect() {
    this.mapTarget.style.height = '100%';
    const firstExperience = this.experienceTargets[0];
    const firstPosition = { lat: parseFloat(firstExperience.dataset.latitude), lng: parseFloat(firstExperience.dataset.longitude) };
    const map = new google.maps.Map(this.mapTarget, {
      center: firstPosition,
      zoom: 8,
    });

    window.initMap = map;

    this.experienceTargets.forEach((experience) => {
      const position = { lat: parseFloat(experience.dataset.latitude), lng: parseFloat(experience.dataset.longitude) };
      const marker = new google.maps.Marker({
        position,
        map
      });
    });
  }
}

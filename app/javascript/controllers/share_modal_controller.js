import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  copyLink() {
    navigator.clipboard.writeText(this.element.dataset.shareUrl);
  }
 
  shareFacebook() {
    Turbo.visit(this.buildShareFacebookUrl());
  } 

  buildShareFacebookUrl() {
    return `${"http://www.facebook.com/sharer.php?u="}${this.element.dataset.shareUrl}`;
  }

  shareWhatsapp() {
    Turbo.visit(this.buildShareWhatsappUrl());
  } 

  buildShareWhatsappUrl() {
    return `${"whatsapp://send?text="}${this.element.dataset.shareUrl}`;
  }

  shareTwitter() {
    Turbo.visit(this.buildShareTwitterUrl());
  } 

  buildShareTwitterUrl() {
    return `${"http://twitter.com/intent/tweet/?url="}${this.element.dataset.shareUrl}`;
  }

  shareMessenger() {
    Turbo.visit(this.buildShareMessengerUrl());
  } 

  buildShareMessengerUrl() {
    return `${"fb-messenger://share/?link="}${this.element.dataset.shareUrl}`;
  }

  shareTelegram() {
    Turbo.visit(this.buildShareTelegramUrl());
  } 

  buildShareTelegramUrl() {
    return `${"https://telegram.me/share/url?url="}${this.element.dataset.shareUrl}`;
  }
}

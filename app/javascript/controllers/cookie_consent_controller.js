import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["banner"]

  connect() {
    if (!localStorage.getItem("cookie_consent")) {
      this.bannerTarget.classList.remove("hidden")
    }
  }

  accept() {
    localStorage.setItem("cookie_consent", "accepted")
    this.bannerTarget.classList.add("hidden")
  }

  refuse() {
    localStorage.setItem("cookie_consent", "refused")
    this.bannerTarget.classList.add("hidden")
  }
}

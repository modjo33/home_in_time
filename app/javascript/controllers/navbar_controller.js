import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["mobileMenu", "hamburger", "bar"]

  connect() {
    this.onScroll = this.handleScroll.bind(this)
    window.addEventListener("scroll", this.onScroll, { passive: true })
    this.handleScroll()
  }

  disconnect() {
    window.removeEventListener("scroll", this.onScroll)
  }

  handleScroll() {
    if (window.scrollY > 50) {
      this.barTarget.classList.add("bg-[#0a0a0a]/95", "backdrop-blur-md", "shadow-lg")
      this.barTarget.classList.remove("bg-transparent")
    } else {
      this.barTarget.classList.remove("bg-[#0a0a0a]/95", "backdrop-blur-md", "shadow-lg")
      this.barTarget.classList.add("bg-transparent")
    }
  }

  toggleMobile() {
    this.mobileMenuTarget.classList.toggle("hidden")
    this.hamburgerTarget.classList.toggle("hamburger-active")
  }

  closeMobile() {
    this.mobileMenuTarget.classList.add("hidden")
    this.hamburgerTarget.classList.remove("hamburger-active")
  }
}

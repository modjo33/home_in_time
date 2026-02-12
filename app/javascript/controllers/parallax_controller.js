import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["background"]

  connect() {
    this.onScroll = this.scroll.bind(this)
    window.addEventListener("scroll", this.onScroll, { passive: true })
  }

  disconnect() {
    window.removeEventListener("scroll", this.onScroll)
  }

  scroll() {
    const scrolled = window.scrollY
    const rate = scrolled * 0.3
    if (this.hasBackgroundTarget) {
      this.backgroundTarget.style.transform = `translateY(${rate}px)`
    }
  }
}

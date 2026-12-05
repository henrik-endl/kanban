import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  close(event) {
    const frame = this.element.closest("turbo-frame")
    if (!frame) return

    event?.preventDefault()
    frame.removeAttribute("src")
    frame.innerHTML = ""
  }

  closeOnBackdrop(event) {
    if (event.target === this.element) this.close(event)
  }
}

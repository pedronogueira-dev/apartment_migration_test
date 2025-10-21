import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["select"]

  connect() {
    // broadcast once on connect so pages initialize with the current value
    this.broadcast()
  }

  change() {
    this.broadcast()
  }

  broadcast() {
    const id = this.hasSelectTarget ? (this.selectTarget.value || "") : ""
    // You can add more fields (e.g., subdomain) if you want later
    window.dispatchEvent(new CustomEvent("tenant:changed", { detail: { id } }))
  }
}
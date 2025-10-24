import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["select"]

  connect() {
    // ensure a cookie exists even if user never interacts
    this.syncCookie()
    this.broadcast()
  }

  change() {
    this.syncCookie()
    this.broadcast()
  }

  broadcast() {
    const id = this.hasSelectTarget ? (this.selectTarget.value || "") : ""
    window.dispatchEvent(new CustomEvent("tenant:changed", { detail: { id } }))
  }

  syncCookie() {
    const id = this.hasSelectTarget ? (this.selectTarget.value || "") : ""

    document.cookie = `current_tenant_id=${encodeURIComponent(id)}; Path=/; SameSite=Lax`
  }
}

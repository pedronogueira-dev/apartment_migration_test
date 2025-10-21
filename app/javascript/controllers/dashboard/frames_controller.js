import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    connectionsSrc: String,
    entriesSrc: String
  }

  connect() {
    this.listener = (e) => this.reload(e.detail?.id || "")
    window.addEventListener("tenant:changed", this.listener)

    // initialize using the current value in the layout select (in case the event fired earlier)
    const select = document.getElementById("layout_current_tenant_id")
    const initialId = select ? (select.value || "") : ""
    this.reload(initialId)
  }

  disconnect() {
    window.removeEventListener("tenant:changed", this.listener)
  }

  reload(tenantId) {
    const qs = `?current_tenant_id=${encodeURIComponent(tenantId)}`
    const connections = document.getElementById("connections_frame")
    const entries     = document.getElementById("entries_frame")

    if (connections && this.connectionsSrcValue) {
      const url = this.connectionsSrcValue + qs
      if (connections.src !== url) connections.src = url
    }
    if (entries && this.entriesSrcValue) {
      const url = this.entriesSrcValue + qs
      if (entries.src !== url) entries.src = url
    }
  }
}
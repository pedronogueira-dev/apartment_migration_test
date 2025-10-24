import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.onTenantChanged = (e) => { this.currentTenantId = e.detail?.id || "" }
    window.addEventListener("tenant:changed", this.onTenantChanged)

    this.onBeforeFetch = (e) => {
      const id = this.currentTenantId ?? this.readCookie("current_tenant_id") ?? ""
      e.detail.fetchOptions.headers ||= {}
      e.detail.fetchOptions.headers["X-Current-Tenant-Id"] = id
    }
    addEventListener("turbo:before-fetch-request", this.onBeforeFetch, { passive: true })

    // optional: also patch window.fetch so custom fetch() calls include the header
    const orig = window.fetch.bind(window)
    window.fetch = (input, init = {}) => {
      init.headers ||= {}
      if (!(init.headers instanceof Headers)) init.headers = new Headers(init.headers)
      if (!init.headers.has("X-Current-Tenant-Id")) {
        const id = this.currentTenantId ?? this.readCookie("current_tenant_id") ?? ""
        init.headers.set("X-Current-Tenant-Id", id)
      }
      return orig(input, init)
    }
  }

  disconnect() {
    window.removeEventListener("tenant:changed", this.onTenantChanged)
    removeEventListener("turbo:before-fetch-request", this.onBeforeFetch)
  }

  readCookie(name) {
    const m = document.cookie.match(new RegExp(`(?:^|; )${name}=([^;]*)`))
    return m ? decodeURIComponent(m[1]) : null
  }
}

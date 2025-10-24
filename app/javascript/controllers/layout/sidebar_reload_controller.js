import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.apply(this.currentTenantId())
    this.listener = (e) => this.apply(e.detail?.id ?? "")
    window.addEventListener("tenant:changed", this.listener)
  }

  disconnect() {
    window.removeEventListener("tenant:changed", this.listener)
  }

  currentTenantId() {
    const select = document.getElementById("layout_current_tenant_id")
    return select ? (select.value ?? "") : ""
  }

  apply(tenantId) {
    const hasTenant = !!tenantId && tenantId !== ""

    this.element.querySelectorAll('[data-tenant-only="true"]').forEach((li) => {
      const link = li.querySelector("a")
      // visually hide or show
      li.classList.toggle("sidebar-item--hidden", !hasTenant)

      // mark semantic disable for accessibility and clarity
      if (link) {
        link.toggleAttribute("disabled", !hasTenant)
        link.setAttribute("aria-disabled", (!hasTenant).toString())
      }
    })
  }
}
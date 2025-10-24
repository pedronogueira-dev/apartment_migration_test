# frozen_string_literal: true

module TenantResolution
  extend ActiveSupport::Concern

  private

  def selected_tenant
    header_id = request.headers["X-Current-Tenant-Id"].presence
    cookie_id = cookies["current_tenant_id"].presence
    tenant_id = header_id || cookie_id
    Tenant.find_by(id: tenant_id)
  ensure
    vary = [ response.get_header("Vary"), "X-Current-Tenant-Id", "Cookie" ].compact.join(", ")
    response.set_header("Vary", vary)
  end
end

class TenantShardSelector
  def initialize(app)
    @app = app
  end

  def call(env)
    req = ActionDispatch::Request.new(env)
    tenant = selected_tenant(req)

    shard_name = tenant&.subdomain&.to_sym || :default
    # can be same keys, different DBs
    Rails.logger.info("[TenantShardSelector] path=#{req.path} tenant=#{tenant&.id} shard=#{shard_name}")
    status, headers, response = nil

    ConnectionSwitcher.switch_shard(shard_name) do
      status, headers, response = @app.call(env)
    end

    headers["X-Current-Tenant-Id"] = tenant&.id || ""
    Rack::Utils.set_cookie_header!(
      headers,
      "current_tenant_id",
      value: tenant&.id || "",
      path: "/",
      httponly: false,
      same_site: :lax
    )

    Rails.logger.info("[TenantShardSelector] path=#{req.path} done")
    [ status, headers, response ]
  end

  def selected_tenant(req)
    header_id = req.headers["X-Current-Tenant-Id"].presence
    cookie_id = req.cookies["current_tenant_id"].presence
    tenant_id = header_id || cookie_id

    Tenant.find_by(id: tenant_id)
  end
end

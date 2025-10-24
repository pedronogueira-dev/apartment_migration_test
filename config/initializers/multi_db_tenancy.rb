# resolver = ->(request) do
#   shard_name = Tenant.find_by(id: request.headers["X-Current-Tenant-Id"] || request.cookies["current_tenant_id"])&.subdomain
#   shard_name || :default
# end

# Rails.configuration.middleware.use(
#   ActiveRecord::Middleware::ShardSelector,
#   resolver,
#   class_name: "TenantRecord", lock: true
# )

# Rails.configuration.middleware.use(
#   ActiveRecord::Middleware::ShardSelector,
#   resolver,
#   class_name: "IotRecord", lock: true
# )

# DIDNT WORK AS DISTINCT SELECTORS
# RAILS STILL RUNS BOTH
# BUT 1st locks the 2nd

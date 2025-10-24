require_relative "boot"

require "rails/all"
require_relative "./middleware/tenant_shard_selector"
# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module ApartmentMigrationTest
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    config.active_record.schema_migrations_table_name   = "public.schema_migrations"
    config.active_record.internal_metadata_table_name   = "public.ar_internal_metadata"
    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")
    Rails.autoloaders.main.collapse(Rails.root.join("lib/core_extended"))
    Dir[File.join(Rails.root, "lib", "core_extended", "*.rb")].sort.each { |file| require file }

    # config.active_record.shard_selector = { lock: true }
    # config.active_record.shard_resolver = ->(request) { Tenant.find_by(id: request.cookie_jar["current_tenant_id"]) }
    config.x.tenant.header_key = "X-Current-Tenant-Id"
    config.x.tenant.cookie_key = "current_tenant_id"
    config.middleware.insert_after ActionDispatch::Session::CookieStore, TenantShardSelector
  end
end

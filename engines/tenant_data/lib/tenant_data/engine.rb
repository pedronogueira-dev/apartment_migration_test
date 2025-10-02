module TenantData
  class Engine < ::Rails::Engine
    isolate_namespace TenantData
    config.generators.api_only = true
  end
end

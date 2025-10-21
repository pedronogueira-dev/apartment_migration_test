require_relative "config"
module TenantData
  class Engine < ::Rails::Engine
    isolate_namespace TenantData
    config.generators.api_only = true

    config.tenant_data = ActiveSupport::InheritableOptions.new(
      base_record_klass_name: "TenantData::ApplicationRecord"
    )

    initializer "tenant_data.apply_config", before: :eager_load! do
      val = config.tenant_data.base_record_klass_name
      klass = case val
      when String then val
      when Class  then val.to_s
      end

      TenantData::Config.base_record_klass_name = klass
    end
  end
end

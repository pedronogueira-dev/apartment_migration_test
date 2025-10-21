require_relative "config"
module IotData
  class Engine < ::Rails::Engine
    isolate_namespace IotData
    config.generators.api_only = true

    config.iot_data = ActiveSupport::InheritableOptions.new(
      base_record_klass_name: "IotData::ApplicationRecord"
    )

    initializer "iot_data.apply_config", before: :eager_load! do
      val = config.iot_data.base_record_klass_name
      klass = case val
      when String then val
      when Class  then val.to_s
      end

      IotData::Config.base_record_klass_name = klass
    end
  end
end

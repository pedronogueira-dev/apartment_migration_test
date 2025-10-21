module IotData
  class Engine < ::Rails::Engine
    isolate_namespace IotData
    config.generators.api_only = true
  end
end

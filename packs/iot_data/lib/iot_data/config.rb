module IotData
  module Config
    # Default works in single-DB hosts with zero config
    mattr_accessor :base_record_klass_name, default: "IotData::ApplicationRecord"


    def self.base_record_klass
      base_record_klass_name.safe_constantize
    end
  end
end

# Rails.application.config.to_prepare do
#   shards =  {
#               default: { writing: :primary }
#             }.merge(
#               Tenants::SHARDS.index_with { |subdomain| { writing: "iot_#{subdomain}".to_sym } }
#             ).freeze

#   # The class is defined in the engine (single source of truth)
#   IotData::ApplicationRecord.abstract_class = true
#   IotData::ApplicationRecord.connects_to(shards: shards)
# end

Rails.configuration.iot_data.base_record_klass_name = "::IotRecord" if Rails.configuration.respond_to?(:iot_data)

class IotData::ApplicationRecord < ::ApplicationRecord
  self.abstract_class = true

  connects_to shards: {
                        default: { writing: :primary }
                      }.merge(
                        Tenants::SHARDS.index_with { |subdomain| { writing: "iot_#{subdomain}".to_sym } }
                      ).freeze

  class << self
    def connection
      super
    rescue ActiveRecord::ConnectionNotDefined
      ActiveRecord::Base.connected_to(role: :writing, shard: :default) { super }
    end
  end
end

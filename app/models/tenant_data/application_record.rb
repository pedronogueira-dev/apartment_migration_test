class TenantData::ApplicationRecord < ::ApplicationRecord
  self.abstract_class = true
  connects_to shards: {
                        default: { writing: :primary }
                      }.merge(
                        Tenants::SHARDS.index_with { |subdomain| { writing: "tenant_#{subdomain}".to_sym } }
                      ).freeze

  class << self
    # Ensures unknown shards will default
    def connection
      super
    rescue ActiveRecord::ConnectionNotDefined
      ActiveRecord::Base.connected_to(role: :writing, shard: :default) { super }
    end
  end
end

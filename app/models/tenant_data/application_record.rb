class TenantData::ApplicationRecord < ::ApplicationRecord
  self.abstract_class = true
  connects_to shards: {
                        default: { writing: :primary }
                      }.merge(
                        Tenants::SHARDS.index_with { |subdomain| { writing: "tenant_#{subdomain}".to_sym } }
                      ).freeze
end

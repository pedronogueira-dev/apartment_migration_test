class TenantRecord < ::ApplicationRecord
  self.abstract_class = true
  shards =  {
              default: { writing: :primary }
            }.merge(
              Tenants::SHARDS.index_with { |subdomain| { writing: "tenant_#{subdomain}".to_sym } }
            ).freeze

  # The class is defined in the engine (single source of truth)

  connects_to(shards: shards)
end

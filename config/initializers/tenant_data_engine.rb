Rails.application.config.to_prepare do
  shards =  {
              default: { writing: :primary }
            }.merge(
              Tenants::SHARDS.index_with { |subdomain| { writing: "tenant_#{subdomain}".to_sym } }
            ).freeze

  # The class is defined in the engine (single source of truth)
  TenantData::ApplicationRecord.abstract_class = true
  TenantData::ApplicationRecord.connects_to(shards: shards)
end

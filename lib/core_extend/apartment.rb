module Apartment
  module Tenant
    extend self
    DEFAULT_SHARD = :default
    def switch(tenant_key = "default")
      shard = normalize_shard!(tenant_key)
      prev  = Thread.current[:tenant_shard] || DEFAULT_SHARD
      Thread.current[:tenant_shard] = shard
      ActiveRecord::Base.connected_to(role: :writing, shard: shard) { yield }
    ensure
      Thread.current[:tenant_shard] = prev
    end

    def switch!(tenant_key = "public")
      raise "Unimplemented method. Replace with Apartment::Tenant.switch or ActiveRecord::Base.connected_to(role: :writing, shard: shard) directly."
    end
    # def switch!(tenant_key = "default")
    #   shard = normalize_shard!(tenant_key)
    #   Thread.current[:tenant_shard] = shard
    #   ActiveRecord::Base.connected_to(role: :writing, shard: shard)
    # end

    def reset!
      Thread.current[:tenant_shard] = nil
      ActiveRecord::Base.connected_to(role: :writing, shard: nil)
    end

    def current
      Thread.current[:tenant_shard] || DEFAULT_SHARD
    end

    private
    def normalize_shard!(tenant_key)
      key = tenant_key.to_s.downcase.to_sym
      ::Tenant.find_by(subdomain: key) ? key : DEFAULT_SHARD
    end
  end
end

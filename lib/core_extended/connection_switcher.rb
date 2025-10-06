module ConnectionSwitcher
  ROLE   = :writing
  class << self
    def normalize_shard(key)
      shard_key = key.to_s.downcase.strip.to_sym

      if shard_key.empty? || !Tenants::SHARDS.include?(shard_key)
        :default
      else
        shard_key
      end
    end

    def switch_shard(key)
      shard = normalize_shard(key)

      TenantData::ApplicationRecord.connected_to(role: ROLE, shard: shard) do
        IotData::ApplicationRecord.connected_to(role: ROLE, shard: shard) do
          yield
        end
      end
    end
  end
end

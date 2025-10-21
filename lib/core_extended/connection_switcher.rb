module ConnectionSwitcher
  ROLE   = :writing
  class << self
    attr_reader :current_shard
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

      TenantData::Config.base_record_klass.connected_to(role: ROLE, shard: shard) do
        IotData::Config.base_record_klass.connected_to(role: ROLE, shard: shard) do
          @current_shard = shard
          yield
        end
      end
    ensure
      @current_shard = :default
    end
  end
end

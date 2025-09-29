class PublicRecord < ApplicationRecord
  self.abstract_class = true

  connects_to shards: {
                        default: { writing: :primary }
                      }.freeze

  class << self
    # Always resolve the connection under the :default shard
    def connection
      ActiveRecord::Base.connected_to(role: :writing, shard: :default) { super }
    end

    # Some Rails paths ask for the pool directly; guard that too
    def connection_pool
      ActiveRecord::Base.connected_to(role: :writing, shard: :default) { super }
    end
  end
end
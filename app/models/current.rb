class Current < ActiveSupport::CurrentAttributes
  # declare attributes you’ll use across the request
  attribute :user, :tenant, :shard, :request_id, :ip, :time_zone, :locale
end

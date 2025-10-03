module ModelAliases
  # temporary alias to allow frontend testing without much change
  def self.included(base)
    base.const_set(:EntryPoint, TenantData::EntryPoint) if defined?(TenantData::EntryPoint)
    base.const_set(:Entry,      IotData::Entry)      if defined?(IotData::Entry)
  end
end
# frozen_string_literal: true

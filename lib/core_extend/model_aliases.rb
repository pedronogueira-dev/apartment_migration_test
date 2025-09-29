module ModelAliases
  # temporary alias to allow frontend testing without much change
  def self.included(base)
    base.const_set(:EntryPoint, Tenant::EntryPoint) if defined?(Tenant::EntryPoint)
    base.const_set(:Value,      Iot::Entry)      if defined?(Iot::Entry)
  end
end
# frozen_string_literal: true
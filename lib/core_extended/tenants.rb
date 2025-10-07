module Tenants
  config_path =
    if ENV["USE_MULTI_DB"].present?
      Rails.root.join("config/tenants_multidb.yml")
    else
      Rails.root.join("config/tenants.yml")
    end
  # Parse ERB so you can still use <%= %> in your YAML if needed

  raw = ERB.new(File.read(config_path)).result
  CONFIG = YAML.safe_load(raw, aliases: true, symbolize_names: true)[Rails.env.to_sym].freeze

  SHARDS = CONFIG.keys.freeze
  CONTEXTS = CONFIG.values.map(&:keys).uniq.flatten.freeze
  SHARDS_WITH_PRIMARY = ([ :primary ] + SHARDS).uniq.freeze

  def self.db_configuration_for_context(subdomain, context, indent: 1)
    indent_spaces = "  " * indent
    config = CONFIG[subdomain.to_sym][context.to_sym]

    return nil unless config

    config.map { |k, v| "#{indent_spaces}#{k}: #{v}" }.flatten.join("\n")
  end

  def self.tenant_db_configurations(subdomain, indent: 0)
    indent_spaces = "  " * indent
    configs = CONTEXTS.map do |context|
      "#{indent_spaces}#{context}_#{subdomain}:\n#{db_configuration_for_context(subdomain, context, indent: indent + 1)}"
    end.compact.join("\n")
  end
end

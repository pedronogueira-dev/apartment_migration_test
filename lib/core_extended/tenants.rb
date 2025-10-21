module Tenants
  TENANTS_FILES = Rails.root.join("config", "tenants", Rails.env, "*.yml")
  # Parse ERB so you can still use <%= %> in your YAML if needed

  def self.read_config
    Dir.glob(TENANTS_FILES).sort.each_with_object({}) do |path, acc|
      shard_key = File.basename(path, File.extname(path)).to_sym
      raw_yml   = ERB.new(File.read(path)).result
      configs  = YAML.safe_load(raw_yml, aliases: true, symbolize_names: true)

      unless configs.is_a?(Hash)
        raise ArgumentError, "Expected a Hash at top-level in #{path}, got #{configs.class}"
      end

      configs = case configs
      when Hash
             configs.transform_keys(&:to_sym)
      else
             configs
      end

      acc[shard_key] = configs
    end
  end

  CONFIG = read_config.freeze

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
    return "" unless SHARDS.include?(subdomain.to_sym)

    indent_spaces = "  " * indent
    configs = CONTEXTS.map do |context|
      "#{indent_spaces}#{context}_#{subdomain}:\n#{db_configuration_for_context(subdomain, context, indent: indent + 1)}"
    end.compact.join("\n")
  end
end

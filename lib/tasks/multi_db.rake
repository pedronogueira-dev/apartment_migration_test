# lib/tasks/multi_db.rake
namespace :multi_db do
  # This runs before :environment for any tasks that depend on it

  desc "Validate that target multi-DBs exist"
  task validate:  [ :environment ] do |_, args|
    ENV["USE_MULTI_DB"] = "1"
    if defined?(Tenants)
      Object.send(:remove_const, :Tenants)
    end
    load Rails.root.join("lib/core_extended/tenants.rb")
    subs =
      if args[:subdomain].present?
        [ args[:subdomain].to_s ]
      else
        Tenants::SHARDS.map(&:to_s)
      end

    failures = []
    subs.each do |sub|
      Tenants::CONTEXTS.each do |ctx|
        config = (Tenants::CONFIG.dig(sub.to_sym, ctx.to_sym) || {}).transform_keys(&:to_s)
        next unless config

        db_name = config.fetch("database")

        connection_params = {
          host: config[:host] || "localhost",
          dbname: "postgres", # Connect to the default 'postgres' database to query system catalogs
          user: config[:database_username],
          password: config[:database_password],
          port: config[:port] || 5432
        }
        exists = false
        PG.connect(connection_params) do |conn|
          result = conn.exec("SELECT 1 FROM pg_database WHERE datname = '#{db_name}';")
          exists = result.ntuples > 0
        rescue PG::Error => e
          puts "[#{sub}][#{ctx}] #{db_name} => MISSING (#{e.message})"
          failures << [ ctx, sub, db_name ]
        end

        if exists
          puts "[#{sub}][#{ctx}] #{db_name} => OK"
        else
          puts "[#{sub}][#{ctx}] #{db_name} => MISSING"
          failures << [ ctx, sub, db_name ]
        end
      end
    end

    abort("Missing DBs: #{failures}") if failures.any?
    puts "All configured databases are present."
    failures
  end

  desc "Create ALL databases missing per validation (optional: SUBDOMAIN)"
  task :create_missing, [ :subdomain ] => [ :environment ] do |_, args|
    ENV["USE_MULTI_DB"] = "1"
    if defined?(Tenants)
      Object.send(:remove_const, :Tenants)
    end
    load Rails.root.join("lib/core_extended/tenants.rb")
    subs =
      if args[:subdomain].present?
        [ args[:subdomain].to_s ]
      else
        Tenants::SHARDS.map(&:to_s)
      end

    failures = []
    subs.each do |sub|
      Tenants::CONTEXTS.each do |ctx|
        config = (Tenants::CONFIG.dig(sub.to_sym, ctx.to_sym) || {}).transform_keys(&:to_s)
        next unless config

        db_name = config.fetch("database")

        connection_params = {
          host: config[:host] || "localhost",
          dbname: "postgres", # Connect to the default 'postgres' database to query system catalogs
          user: config[:database_username],
          password: config[:database_password],
          port: config[:port] || 5432
        }
        PG.connect(connection_params) do |conn|
          result = conn.exec("SELECT 1 FROM pg_database WHERE datname = '#{db_name}';")
          if result.ntuples > 0
            puts "[#{sub}][#{ctx}] #{db_name} => OK"
          else
            puts "[#{sub}][#{ctx}] #{db_name} => MISSING"
            failures << [ ctx, sub, db_name ]
          end
        rescue PG::Error => e
          puts "[#{sub}][#{ctx}] #{db_name} => MISSING (#{e.message})"
          failures << [ ctx, sub, db_name ]
        end
      end
    end

    if failures.empty?
      puts "Nothing to create. All configured databases are present."
      next
    end

    puts "Creating #{failures.size} databases…"
    failures.each do |ctx, sub, db_name|
      raw_cfg = Tenants::CONFIG.dig(sub.to_sym, ctx.to_sym)
      cfg     = raw_cfg.transform_keys(&:to_s)
      host    = cfg["host"] || ENV["DB_HOST"] || "localhost"
      user    = cfg["username"] || cfg["database_username"] || ENV["DB_USER"]
      pass    = cfg["password"] || cfg["database_password"] || ENV["DB_PASSWORD"]
      port    = (cfg["port"] || ENV["DB_PORT"] || 5432).to_i

      # CREATE DATABASE "<name>" with proper identifier quoting
      ident = %("#{db_name.gsub('"', '""')}")
      begin
        PG.connect(host: host, user: user, password: pass, port: port, dbname: "postgres") do |conn|
          # double-check existence to avoid race
          ok = conn.exec_params("SELECT 1 FROM pg_database WHERE datname = $1", [ db_name ]).ntuples == 1
          unless ok
            conn.exec("CREATE DATABASE #{ident}")
            puts "Created [#{sub}][#{ctx}] #{db_name}"
          else
            puts "Skipped (already exists) [#{sub}][#{ctx}] #{db_name}"
          end
        end
      rescue PG::Error => e
        warn "FAILED to create [#{sub}][#{ctx}] #{db_name}: #{e.message}"
      end
    end

    puts "Done."
  end

  desc "Validate that target multi-DBs exist"
  task drop_tables:  [ :environment ] do |_, args|
    ENV["USE_MULTI_DB"] = "1"
    if defined?(Tenants)
      Object.send(:remove_const, :Tenants)
    end
    load Rails.root.join("lib/core_extended/tenants.rb")
    subs =
      if args[:subdomain].present?
        [ args[:subdomain].to_s ]
      else
        Tenants::SHARDS.map(&:to_s)
      end

    failures = []
    subs.each do |sub|
      Tenants::CONTEXTS.each do |ctx|
        config = (Tenants::CONFIG.dig(sub.to_sym, ctx.to_sym) || {}).transform_keys(&:to_s)
        next unless config

        db_name = config.fetch("database")

        connection_params = {
          host: config[:host] || "localhost",
          dbname: "postgres", # Connect to the default 'postgres' database to query system catalogs
          user: config[:database_username],
          password: config[:database_password],
          port: config[:port] || 5432
        }
        PG.connect(connection_params) do |conn|
          result = conn.exec("SELECT 1 FROM pg_database WHERE datname = '#{db_name}';")
          if result.ntuples > 0
            conn.exec('DROP DATABASE "' + db_name.gsub('"', '""') + '"')
            puts "[#{sub}][#{ctx}] #{db_name} => DROPPED"
          else
            puts "[#{sub}][#{ctx}] #{db_name} => NOT FOUND"
          end
        rescue PG::Error => e
          puts "[#{sub}][#{ctx}] #{db_name} => MISSING (#{e.message})"
          failures << [ ctx, sub, db_name ]
        end
      end
    end

    puts "Done"
  end
end
